Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A7D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 13:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1nRzY7x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7213D10EED5;
	Thu, 24 Dec 2026 13:16:53 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6178510F27A
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 13:16:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5AF7C60E64;
 Thu, 24 Dec 2026 13:16:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACAA71F000D9;
 Thu, 24 Dec 2026 13:16:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798118206;
 bh=Ju51NSURs/DM5j6ba/63Y03lKaDGgIiKCgvpGWAibcI=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=R1nRzY7xvlD/Js5gTN1UAsd5o8EQ0FTTY79rzn833cwJvGHvFKw6tCOJ7NvxnGhBu
 pf7SkYaVdQq+EL6vXw9+97SYvfmD0HN+zonke1ZNxsfjq0EEp6Vxc2SETNLdZM38ft
 q3uouqEc7LyR+3nNptCTrD3FSxC0oqUdC/XIgld6TpUSZ1I6AnbaQy8ot99OQYjn2k
 4DHa4dJtmaHkj2J56KF22q8BP2ouXIh2dxVzghG97JXKf5nY7wsY6E1U0R9WEohY3G
 kLP0qy5qVQDmIdcdUaGmcsyHj8JyyJJxcgg7idf1ebbWAimTs1P3JBEiBNEmeKK01c
 rXkd7EztL21Ag==
Message-ID: <sashiko-outbox-287359@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add
 supplies
To: "Alexey Charkov" <alchark@flipper.net>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
References: <20261224-rk3576-hdmi-supplies-v1-0-de2670cf7eb9@flipper.net>
 <20261224-rk3576-hdmi-supplies-v1-1-de2670cf7eb9@flipper.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:16:45 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: phy: rk3588-hdptx-phy collapses four power pins
  into two supplies
--

commit 470b61b6a4c9ff98c67039cd64d717ece2817ed8
Author: Alexey Charkov <alchark@flipper.net>

dt-bindings: phy: rockchip,rk3588-hdptx-phy: Add supplies

This commit adds avdd-0v75-supply and vddio-1v8-supply properties to the
Rockchip RK3588/RK3576 HDMI/eDP TX PHY binding and updates the example node.

> diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-=
phy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.=
yaml
> index 7a307f45cdecf..70233e923d1df 100644
> --- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> +++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-hdptx-phy.yaml
> @@ -46,6 +46,17 @@ properties:
>      minItems: 4
>      maxItems: 7
> =20
> +  avdd-0v75-supply:
> +    description:
> +      Supply for the 0.75V digital and analog power pins of the PHY, i.e.
> +      VDD_0V75 and AVDD_0V75 on RK3588, AVDDD0V75 and AVDDC0V75 on RK357=
6.
> +
> +  vddio-1v8-supply:
> +    description:
> +      Supply for the 1.8V common and I/O power pins of the PHY, i.e.
> +      VDD_CMN_1V8 and VDD_IO_1V8 on RK3588, AVDDCMN1V8 and AVDDIO1V8 on
> +      RK3576.
> +

[Severity: Medium]
Should this binding expose four separate supply properties instead of
collapsing the four physical power pins into avdd-0v75-supply and
vddio-1v8-supply?

In-tree boards such as rk3588-evb1-v10.dts already provide separate 0.75V
PMIC LDO rails (vdd_0v75_hdmi_edp_s0 and avdd_0v75_s0).  If a board powers a
pair of pins from separate switchable regulators, this binding cannot
describe both, leaving the unreferenced rail to be disabled as unused.

Adding the omitted pins later would create DT ABI ambiguity, since these two
properties would mean both pins in older DTBs and only one in newer ones.
Defining four supply properties matching the four physical pins avoids this,
and boards sharing a rail can pass the same regulator phandle to both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-rk3576-hdm=
i-supplies-v1-0-de2670cf7eb9@flipper.net?part=3D1
