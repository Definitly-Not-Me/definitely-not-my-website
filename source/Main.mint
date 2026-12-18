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

component Footer {
  style border {
    padding: 1rem 2rem;
    text-align: center;
    border-top: 5px dashed #8b949e;
    max-width: 70vw;
    margin: 10px auto;

    a {
      color: #58a6ff;
      text-decoration: none;
      font-weight: bold;

      &:hover {
        text-decoration: underline;
        color: #02b046;
      }
    }
  }

  fun render : Html {
    <div::border>
      <<#MARKDOWN
      Made with [Mint](mint-lang.com/)🍃 -- commit [a099dec](github.com/Definitly-Not-Me/definitely-not-my-website)"
      MARKDOWN
    </div>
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

  style base {
    case Theme.mode {
      "light" =>
        background: #e5e7eb;
        color: #333;

      =>
        background: #333;
        color: #FFF;
    }

    button {
      padding: 0.5rem 1.2em;
      border-radius: 6px;
      border: 1px solid #30363d;
      cursor: pointer;
      transition: background-color 0.5s, transform 0.15;
      margin: 6px;

      &:hover {
        background-color: palegoldenrod;
        transform: scale(1.1);
      }
    }
  }

  style content {
    padding: 2rem 1.5rem;
    margin-inline: auto;
    font-size: 18px;
    max-width: 80ch;
  }

  fun changeLang {
    let lang =
      case Locale.get() {
        Just("fr") => "en"
        Just("en") => "fr"
        => "fr"
      }

    Locale.set(lang)
  }

  fun render : Html {
    <div::fadeUp::base>
      <div::content>
        <button onClick={() { Theme.switch() }} aria-label="">"🌗"</button>

        <button onClick={() { changeLang() }}>"🌎" + :btn.lang</button>

        <h1><u>"Hello world!"</u></h1>

        for n, val of :qa {
          <div>
            <h4>val[0]</h4>
            <p>val[1]</p>
          </div>
        }
      </div>

      <Footer/>
    </div>
  }
}

