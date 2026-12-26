PAGES := $(wildcard pages/*.html)
ASSETS := $(wildcard assets/*)
HTML := $(patsubst pages/%,public/%,$(PAGES))

all: public $(HTML)

public: $(ASSETS)
	mkdir -p $@
	$(if $?,cp -R $? $@/)
	touch $@

public/%.html: pages/%.html layout/before.html layout/after.html scripts/buildpage.sh | public
	./scripts/buildpage.sh $<

clean:
	rm -rf -- public/

.PHONY: all clean
