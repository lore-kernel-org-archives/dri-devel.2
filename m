Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5EE7606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:47:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=zkTGlGG3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23F7C10E5C5;
	Sat, 12 Dec 2026 23:47:22 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A706E10E5C5
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:47:15 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b2d14968c9so17578317b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:47:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797119234; cv=none;
 d=google.com; s=arc-20260327;
 b=hz2/MlMWppysTNMdOyDPqvgsDmY7GPBlO8BJhK4LRxSRT739Ph/+oTEY0ZU6RoRBfj
 slU58PZsK+AzPAcqIL/SvI5xMy5bOTS/Pb+9S0/jhBpOOjDw8cGYkapbKLee4ALqMuBa
 Ftf5P/5jwexUF5VgBzZXwOC+XIMh6BE3yTLtDrAydUFkzxNUJtwQ5peQaet4uMtZFXMi
 Pq3qAnZicTMcgaOPdTepsHzRMRIm7v0SjS/x1BvpR48wzSFeQZK5QPGWjblQII6UsX9p
 C1sdc89kMXc4M7Z5ZiZw+VF94hobMt8DLIrY81rnvnTTWSVVc5DFf1RSduMEFoE+rWvy
 30ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
 fh=mt7Wt3cwEX10A++Z4GV8clxpkE0E1HsppaDFdaQ/zPY=;
 b=k6XE+sIMdmRPkB7MkWIQtpFKKbm6PyIhUMwuHYQZ/sEmdA3aq08jzNNqrO8/bdYrrN
 PVkAI+/HwO3t4PN3XAasOiF7BpI9e5qDVajSFn59gjc/qAnB7Os+St6UTvyjSUN0p7cT
 tK185jbUes31EoZlhZSOlUbpTLh/bGuu9A3XuzDUyzbUYL9mD5maanWAdo5exdzJy1vn
 qqz9eXVO35ZUs5fCdKDKHADFkjUaR9TbHyyn/Gw/qeOcMUF1ucvt7AnDfw7jRcjdMAxI
 LUGJ54KXgXhZfNxDTcP9psDgjK2sF3HLCrjnnAh11Wrd7itBM0d8WLtNfw9I7OLT6uUQ
 nDtg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797119234; x=1797724034;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
 b=zkTGlGG3nTrrSLZw7pRrB1OVHuQNZFeh/3F2oD+QocA7iq8SbQhe4XqGyjeISDFzgh
 kUiTsp40Sv1c5YqJVXDLNHSpADTx4+x4jKrZq6K7t9gRq89SDS+QRer8s4zEv8yc8yvR
 fBepavrxJV1HcOB9I0d8iJ3UJUO+GGfrW3jcaoHmMwOYjMOVpKUJiWFX5jRLxnuxKGlq
 IRILn3ephi9NNJgFU0oY/+NJW7fRH4UGw9XLjnEoEgAJpORSmDUTrLKygah3Q6NxbbR8
 eDgeax2Vxv1HkrXMAPadvZVE9G9rwAt66dfJAhOAB058mtfj+2U891kLUIHLQg4HC46U
 sSQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797119234; x=1797724034;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VCVFPYWf0CxRyJuzGiflJ0Vn/DxnppUDw0U48d2Y4eo=;
 b=EzB3vDALwWYVlHGA1hbSbUVB3v4PPtj/ON3jykyUGwSmzQlpusxBFmvBd4A5Jxpdqo
 nA3SBSfteTLoSAPbE40Wc+Yu41qRFJP8mfO/HY46feRAERcNPIdaI9RRvg7NPRVTfdxd
 +EPkBPdIO0ukbODH4uLYCqut0Mq6YgTRlXi7awQ6jutD84GqhJ0B/2OyJsmlLY2GWGtH
 C46fvJQLb9kIO7Wy/LRolwhZkE/FCQ2t1AnabQtoofI33m15cTLRH12bhnL8xxv7zQIp
 DgMW2JA2xTA04Px6gEsCuwMqyezxysweB1RGKCyP+Cv9L/Uu+caT8bmMj8p2A4LyVO5q
 8Cyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZWMbE7T7oxNHIiV/MAAVibCSF5UzqwYWlxsA97xoKYHVOivnRcaUtBgT16jkKO3xfDI6r2MlhTaY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEJ/tlP7/tVURk8Ylks/8XqKvHqFnI5cb+utUI9pGMe2Vel00Ir
 rSzHPLRgm1bg/yQfXee1vPyYHcZC9apF/DqXJSXYAxutpAZhbV/y4kEYsGa+RSVFUYuEuA3NzA8
 NNB42tjWRz6TAwvqxaX5mlm8NkOREU5E=
X-Gm-Gg: AZFdTZegSo167o8gBDSVfi4nK9aO9Fwjz/FjeL+ZZzYhmRP/eb6N0V/v7I0zvs9UYNI
 m4eS9SwsQ/NV3bKJOkQwzS68g6g6DLt4ldT3OUfnIv43V1B9ETXbS715LSUQl1OCumwmnl9YbIA
 aZHMXRh9rKsMOwJ6sJBFLan3OicOCoGpKqsBIN8+PXF7B6mKVh1IcboVBbOt5yhJ8wXxSzbWTTY
 0TQi5Hw7PodQGsgbW0Cc3R+8k0cfKQo6xYntC2iWyvqEztnIgKvnGVSKQati0e0IWOQNsLHOwlf
 kp4yYfHjNqO5gvGuMIicw0J6l7bqT4zH1mPFGp7+rTGOLT0IZZGIWqC6M9Hi8eAXRnl76b5igeW
 gQKBMnrDebEjM1ZPfyE0WFtCpaboVYJgriDXwa421oejOnsJ4NHeLhhZP5OC/B+ZQkwxO/g==
X-Received: by 2002:a05:690c:6893:b0:8b7:6073:2114 with SMTP id
 00721157ae682-8b7775757acmr6327797b3.28.1797119234508; Sat, 12 Dec 2026
 15:47:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
In-Reply-To: <20261212-aml_pll_clock-v2-11-e23b60e8a3d8@aliel.fr>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:47:03 +0100
X-Gm-Features: Aa3M54r1LOfe753yBKdWQiUmQQdxNv9da-5e1E7E56udmu9KyNji_Usywq7hn-c
Message-ID: <CAFBinCCFR5PFMz2jGqFQ9y_Ca_i2twbDfHaq1sPbGyysPjQ8aw@mail.gmail.com>
Subject: Re: [PATCH RFC/RFT v2 11/18] dt-bindings: display: amlogic, meson-vpu:
 add clocks and clock-names
To: linux-kernel-dev@aliel.fr
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jerome Brunet <jbrunet@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Kevin Hilman <khilman@baylibre.com>, Jian Hu <jian.hu@amlogic.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

I'm happy to see this!

On Sat, Dec 12, 2026 at 9:45=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> The VPU driver currently programs the video clock tree (HDMI PLL,
> vid_pll, VCLK/VCLK2 dividers, ENCI/ENCP/VDAC/HDMI-TX muxes and gates)
> through raw HHI register accesses. Converting it to the common clock
> framework requires the VPU node to reference the clocks it configures.
>
> Add the "clocks" and "clock-names" properties describing the 25 clocks
> the driver selects, reparents and gates depending on the output (CVBS
> or HDMI) and the video mode, and make them required since the hardware
> always has them.
>
> The driver keeps looking the clocks up directly in the clock controller
> node when the properties are absent, so older DTs keep working.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> ---
>  .../bindings/display/amlogic,meson-vpu.yaml        | 49 ++++++++++++++++=
++++++
>  1 file changed, 49 insertions(+)
>
> diff --git a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.=
yaml b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> index 3ae45db85ea7..98f955b2a9dc 100644
> --- a/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> +++ b/Documentation/devicetree/bindings/display/amlogic,meson-vpu.yaml
> @@ -74,6 +74,37 @@ properties:
>        - const: vpu
>        - const: hhi
>
> +  clocks:
> +    maxItems: 25
> +
> +  clock-names:
> +    items:
> +      - const: vclk_sel
> +      - const: vclk_div
> +      - const: vclk_div1
> +      - const: vclk_div2
> +      - const: vclk_div4
> +      - const: vclk_div6
> +      - const: vclk_div12
> +      - const: vclk2_sel
> +      - const: vclk2_div
> +      - const: vclk2_div1
> +      - const: cts_enci_sel
> +      - const: cts_encp_sel
> +      - const: cts_vdac_sel
> +      - const: hdmi_tx_sel
> +      - const: cts_enci
> +      - const: cts_encp
> +      - const: cts_vdac
> +      - const: hdmi_tx
> +      - const: hdmi_pll_dco
> +      - const: hdmi_pll_od
> +      - const: hdmi_pll_od2
> +      - const: hdmi_pll
> +      - const: vid_pll
> +      - const: vid_pll_sel
> +      - const: vid_pll_div
Can you please include CLKID_VPU_INTR in the next revision?
This is HHI_GCLK_MPEG2 bit 25 which is still poked by
drivers/gpu/drm/meson/meson_venc.c
It seems to gate the vsync clock. IIRC with that clock disabled the
vsync IRQ never arrives.
