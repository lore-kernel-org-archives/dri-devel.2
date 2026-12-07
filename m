Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E43606A69A
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W3TjmQmb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6902710EFCB;
	Mon,  7 Dec 2026 05:18:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5E40E10E39F
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 05:18:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 29E5B43DA8;
 Mon,  7 Dec 2026 05:18:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2E51F00A11;
 Mon,  7 Dec 2026 05:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796620698;
 bh=ngqY4rMTCpRY2YcgnOsE7BBhGfOsZUFy1C7/p4NiYy8=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=W3TjmQmbK3LDTWi6CSaoT5TRjmzgGr1qm2JXGtJzlC1x+SROne2ENRut7L9etqWDo
 IT9ruPRopqErLiOoRQRjLS2I86epVETKtMnbwCccEaGf9GqAt7yZSvJys+2C97vAhH
 Bd9Bwa675EdhTbKJvtErjLJ9XEcXsjowAresAZpptyZ6gX8Y/nfXSj5JmKyxItBR96
 osAQbfvsiaowOmUI3OY7RuUgWlEuDaYzYPGzufaJk+TljhIgrSBATrqjQQWTuvmetr
 T2Vtg3n4PKoug95PJsvaU2Y/fe86cjxlnPM4G3dwfSm+iZy8w2E8/8F8JeTJH2C09D
 NhJYeNHhPrlzQ==
Message-ID: <sashiko-outbox-253335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-1-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:18:17 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] dt-bindings: display/msm: non-canonical property order in HDMI
  binding
- [Low] dt-bindings: display/msm: incomplete HDMI graph and style issues
  in example
- [Low] dt-bindings: display/msm: commit message omits HDMI PHY and
  OPP/PD changes
--

commit 1fe4847bda37c7371389c24bf2c31e940f303b14
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

> dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
>
> Qualcomm Eliza SoC comes with HDMI IP block, built on top of one
> previously present in MSM8998.  There are just a few differences in
> hardware, mostly about handling clock reparenting, but more notable the
> old binding looked incomplete, thus devices could not be considered
> compatible.  The QFPROM MMIO space is not really part of HDMI, thus do
> not include it in the new device support.
>
> Document also VDD IO supply, which is providing power to external 5V
> elements, like HPD pull ups.  This is not a suuply for internal HDMI
> elements, thus it is valid for older variants as well.
>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
Should the commit message also cover the HDMI PHY and OPP/power-domain
changes in this patch?

The diff adds qcom,eliza-hdmi-phy to patternProperties and adds a
mdss_hdmi_phy example node in qcom,eliza-mdss.yaml, even though the
qcom,eliza-hdmi-phy binding is only introduced later in commit
"dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY".  That
leaves this commit referencing an undocumented compatible in its example;
the MDSS HDMI PHY update may belong in that patch or after it.

hdmi.yaml also adds top-level operating-points-v2, opp-table, and
power-domains properties for all HDMI TX compatibles without mentioning
them alongside vddio-supply in the changelog.

[ ... ]

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mds=
s.yaml b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> index bd4ba91a171f6..089bc139c3955 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,eliza-mdss.yaml

[ ... ]

> @@ -405,6 +415,90 @@ examples:
>              vdds-supply =3D <&vreg_l2b>;
>          };
> =20
> +        hdmi@aea0000 {
> +            compatible =3D "qcom,eliza-hdmi-tx";
> +            reg =3D <0x0aea0000 0x1000>,
> +                  <0x0aee0000 0x1000>;
> +            reg-names =3D "core_physical",
> +                        "hdcp_physical";
> +
> +            interrupts-extended =3D <&mdss 8>;
> +
> +            clocks =3D <&disp_cc_mdss_hdmi_ahbm_clk>,
> +                     <&disp_cc_mdss_hdmi_app_clk>,
> +                     <&disp_cc_mdss_hdmi_pclk_clk>,
> +                     <&disp_cc_mdss_hdmi_intf_clk>,
> +                     <&mdss_hdmi_phy>,
> +                     <&disp_cc_mdss_hdmi_pclk_clk_src>;
> +            clock-names =3D "iface",
> +                          "core",
> +                          "extp",
> +                          "phy_iface",
> +                          "pll",
> +                          "pixel_src";

[Severity: Low]
Should these properties follow the canonical DT property order (compatible,
reg, clocks, clock-names, interrupts, power-domains)?  Here
interrupts-extended appears before clocks and clock-names instead of after
clock-names and before power-domains.

The new qcom,eliza-hdmi-tx conditional block in hdmi.yaml similarly lists
clocks and clock-names before reg and reg-names.

[ ... ]

> +            ports {
> +                #address-cells =3D <1>;
> +                #size-cells =3D <0>;
> +
> +                port@0 {
> +                    reg =3D <0>;
> +
> +                    mdss_hdmi_in: endpoint {
> +                        remote-endpoint =3D <&dpu_intf4_out>;
> +                    };
> +                };
> +
> +                port@1 {
> +                    reg =3D <1>;
> +
> +                    mdss_hdmi_out: endpoint {
> +                        remote-endpoint =3D <&hdmi_0_connector_in>;
> +                    };
> +                };
> +            };
> +
> +            mdss_hdmi_opp_table: opp-table {

[Severity: Low]
Should mdss_mdp in this example also add port@3 with dpu_intf4_out pointing
to &mdss_hdmi_in?  Right now mdss_mdp stops at port@2, leaving the internal
OF graph incomplete compared to the DSI and DP endpoints in the same
example.

Both mdss_hdmi_in and mdss_hdmi_out are also unreferenced in the example,
which triggers the unused-labels check in scripts/dtc/dt-check-style
--mode=3Dstrict.

In addition, the unaddressed child node ports appears before opp-table,
which violates alphabetical ordering in
Documentation/devicetree/bindings/dts-coding-style.rst and triggers the
child-name-order check under strict mode.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-drm-msm-hd=
mi-eliza-v2-0-844fad3d958d@oss.qualcomm.com?part=3D1
