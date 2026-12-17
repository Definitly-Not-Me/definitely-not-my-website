store Theme {
  state mode : String = "light"

  fun switch {
    next {
      mode:
        if mode == "light" {
          "dark"
        } else {
          "light"
        }
    }
  }
}

component FAQItem {
  property question : Html
  property answer : Html

  state isOpen : Bool = false

  fun toggle : Promise(Void) {
    next { isOpen: !isOpen }
  }

  fun render : Html {
    <div/>
  }
}

component Content {
  fun render : Html {
    <div/>
  }
}

component Main {
  style fadeUp {
    opacity: 1;

    @media (prefers-reduced-motion: reduce) {
      animation: none;
    }

    animation: fadeUpKeyframes 0.6s ease-out forwards;

    @keyframes fadeUpKeyframes {
      from {
        opacity: 0.2;
        transform: translateY(50px);
      }

      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
  }

  style body {
    max-width: 80ch;
    margin-inline: auto;
    padding: 2rem 1.5rem;

    case Theme.mode {
      "light" =>
        background: #EEE;
        color: #333;

      =>
        background: #333;
        color: #FFF;
    }
  }

  fun render : Html {
    <div::fadeUp::body>
      <button onClick={() { Theme.switch() }}>"🌗"</button>

      <button
        onClick={
          () {
            let lang =
              case Locale.get() {
                Just("fr") => "en"
                Just("en") => "fr"
                => "fr"
              }

            Locale.set(lang)
          }
        }
      >"🌎" + "Change lang"</button>

      <h1>"Hello world"</h1>

      for n, val of :qa {
        <div>
          <h4>val[0]</h4>
          <p>val[1]</p>
        </div>
      }
    </div>
  }
}

