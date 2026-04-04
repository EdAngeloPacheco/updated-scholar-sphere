import { useId, useMemo, useState } from "react";

export default function AuthorTagInput({
  value,
  onChange,
  suggestions = [],
  placeholder = "Type author name and press Enter...",
  helperText = "Press Enter or click Add for each author.",
}) {
  const [input, setInput] = useState("");
  const datalistId = useId();
  const authors = value ? value.split(",").map((a) => a.trim()).filter(Boolean) : [];
  const normalizedSuggestions = useMemo(
    () => suggestions.map((item) => String(item || "").trim()).filter(Boolean),
    [suggestions],
  );

  const resolveSuggestion = (token) => {
    const found = normalizedSuggestions.find(
      (name) => name.toLowerCase() === token.toLowerCase(),
    );
    return found || token;
  };

  const add = () => {
    const token = input.trim();
    if (!token) return;
    const nextAuthor = resolveSuggestion(token);
    const exists = authors.some((name) => name.toLowerCase() === nextAuthor.toLowerCase());
    if (exists) {
      setInput("");
      return;
    }
    onChange([...authors, nextAuthor].join(", "));
    setInput("");
  };

  const remove = (idx) => onChange(authors.filter((_, i) => i !== idx).join(", "));

  return (
    <div>
      {authors.length > 0 && (
        <div style={{ display: "flex", flexWrap: "wrap", gap: 6, marginBottom: 8 }}>
          {authors.map((author, index) => (
            <span
              key={`${author}-${index}`}
              style={{
                background: "#fff8e1",
                color: "#d4a900",
                fontSize: 12,
                fontWeight: 600,
                padding: "4px 10px",
                borderRadius: 12,
                display: "flex",
                alignItems: "center",
                gap: 6,
                border: "1px solid #f5c40044",
              }}
            >
              {author}
              <button
                onClick={() => remove(index)}
                style={{
                  background: "none",
                  border: "none",
                  cursor: "pointer",
                  color: "#d4a900",
                  fontSize: 14,
                  lineHeight: 1,
                  padding: 0,
                }}
              >
                x
              </button>
            </span>
          ))}
        </div>
      )}

      <div style={{ display: "flex", gap: 8 }}>
        <input
          type="text"
          list={datalistId}
          value={input}
          onChange={(e) => setInput(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === "Enter" || e.key === ",") {
              e.preventDefault();
              add();
            }
          }}
          placeholder={placeholder}
          style={{
            width: "100%",
            background: "#fff",
            border: "1.5px solid #e0e0e0",
            borderRadius: 4,
            padding: "10px 13px",
            fontFamily: "'Barlow',sans-serif",
            fontSize: 14,
            color: "#0d0d0d",
            outline: "none",
            appearance: "none",
            WebkitAppearance: "none",
            transition: "border-color .15s",
            boxSizing: "border-box",
          }}
        />
        <datalist id={datalistId}>
          {normalizedSuggestions.map((name) => (
            <option key={name} value={name} />
          ))}
        </datalist>
        <button
          onClick={add}
          style={{
            background: "#F5C400",
            color: "#0d0d0d",
            border: "none",
            padding: "0 18px",
            fontFamily: "'Barlow Condensed',sans-serif",
            fontSize: 12,
            fontWeight: 800,
            letterSpacing: "1px",
            textTransform: "uppercase",
            cursor: "pointer",
            borderRadius: 4,
            whiteSpace: "nowrap",
          }}
        >
          Add
        </button>
      </div>

      <div style={{ fontSize: 11, color: "#9e9e9e", marginTop: 5 }}>{helperText}</div>
    </div>
  );
}
