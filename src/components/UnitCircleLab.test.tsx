import { describe, expect, it } from "vitest";
import { fireEvent, render, screen } from "@testing-library/react";
import UnitCircleLab, { unitCircleModel } from "./UnitCircleLab";

describe("unit circle to waves", () => {
  it("places cardinal angles and the full-turn boundary on both diagrams", () => {
    for (const [angle, cos, sin, x] of [[0,1,0,36],[90,0,1,102],[180,-1,0,168],[270,0,-1,234],[360,1,0,300]]) {
      const m = unitCircleModel(angle);
      expect([m.cosine, m.sine]).toEqual([cos, sin]);
      expect(m.circle).toEqual({ x: 150 + 100*cos, y: 150 - 100*sin });
      expect(m.wave).toEqual({ x, cosineY: 105 - 70*cos, sineY: 105 - 70*sin });
    }
  });

  it("keeps the projections synchronized and numerically preserves magnitude and half-turn symmetry", () => {
    for (let angle = 0; angle <= 360; angle++) {
      const { cosine, sine, circle, wave } = unitCircleModel(angle);
      expect(cosine*cosine + sine*sine).toBeCloseTo(1, 12);
      expect((circle.x-150)/100).toBeCloseTo((105-wave.cosineY)/70, 12);
      expect((150-circle.y)/100).toBeCloseTo((105-wave.sineY)/70, 12);
      const half = unitCircleModel(angle + 180);
      expect(half.cosine).toBeCloseTo(-cosine, 12);
      expect(half.sine).toBeCloseTo(-sine, 12);
    }
    expect(unitCircleModel(45).sine).toBeCloseTo(Math.SQRT1_2, 12);
    expect(unitCircleModel(45).cosine).toBeCloseTo(Math.SQRT1_2, 12);
  });

  it("updates both diagrams and text with slider and preset buttons, then resets", () => {
    render(<UnitCircleLab />);
    const slider = screen.getByRole("slider", { name: /Angle θ/ });
    expect(slider).toHaveValue("180");
    fireEvent.change(slider, { target: { value: "90" } });
    expect(screen.getByTestId("circle-point")).toHaveAttribute("cy", "50");
    expect(screen.getByTestId("cosine-point")).toHaveAttribute("cx", "102");
    expect(screen.getByTestId("cosine-point")).toHaveAttribute("cy", "105");
    expect(screen.getByTestId("sine-point")).toHaveAttribute("y", "32");
    expect(screen.getByText("θ = 90°; cos θ = 0.0000; sin θ = 1.0000")).toBeInTheDocument();
    fireEvent.click(screen.getByRole("button", { name: "270°" }));
    expect(slider).toHaveValue("270");
    expect(screen.getByRole("img", { name: /Unit circle at 270 degrees: cosine 0.0000, sine -1.0000/ })).toBeInTheDocument();
    expect(screen.getByTestId("sine-point")).toHaveAttribute("y", "172");
    fireEvent.click(screen.getByRole("button", { name: "360°" }));
    expect(screen.getByTestId("cosine-point")).toHaveAttribute("cx", "300");
    fireEvent.click(screen.getByRole("button", { name: "Reset" }));
    expect(slider).toHaveValue("180");
    expect(screen.getByTestId("circle-point")).toHaveAttribute("cx", "50");
  });
});
