Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4580606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 14:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neGgsldr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1705B10F6A2;
	Mon, 21 Dec 2026 14:18:08 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 73F2E10F6B5
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 14:18:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 31D4045040;
 Mon, 21 Dec 2026 14:18:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24551F000E4;
 Mon, 21 Dec 2026 14:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797862681;
 bh=/7F7Gi8Hr1kdW9WSBpKFimasgPJftoim2Yenh4IP7eg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=neGgsldrhxh1YvoUjcke32dVUvmWw/NMRzgmzzB74dYDhyiK7GeE1E5Kno9OQ3Vuy
 l1+bTRPBr6afg9SEJNh1rRTCuHhHxPDvdWjTFx2raO6m9GvY20F66huJETlENFERKd
 hGiupkM9nYLKm8rDzKaH/nTsSqXqHw9Hush2zcGvBk0wSoeBG6Dqz6ZQKsPpRBH+BR
 JrLsquSrBufQrPFRdbsQXPKNLEUM1ipPNPR1Nd1AcfYQP6Kshr3OJdyvxJ5Z8eU4nk
 DCdboFTeCJtZMqK6m/ZjN4RFQH1DINg+s3vrv6b+eHzB12LFl5h7vzDw42klyO3Fp2
 vrT7lq1pDvF+w==
Message-ID: <sashiko-outbox-281789@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/9] drm/msm/hdmi: Split PHY init from power up
To: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
 vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
 <20261221-drm-msm-hdmi-eliza-v3-4-cc003c7f5175@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 14:17:58 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/hdmi: commit message contradicts pre_enable() power_on
  guard
--

commit 10d22168fdbb8663fdc3962c24306f79543068c8
Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

> drm/msm/hdmi: Split PHY init from power up
>
> Future Eliza SoC HDMI PHY and HDMI block require certain clock
> operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
> initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
> since SM8750.
>
> Rework and split the HDMI msm_hdmi_power_on() into smaller steps:
>
> 1. Leave untouched logic related to runtime PM (power on the domain).
>    This is done only once, guarded by "if (hdmi->power_on) {" condition,
>
> 2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
>    PHY with new msm_hdmi_phy_init() as it was previously powered down.
>    Currently no-op for all the PHYs,
>
> 3. Similarly, for every enable prepare and set rate of HDMI pixclock
>    (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
>    later and should happen after the HDMI PHY is initialized (point 2
>    above).
>
> Commit should have no practical impact on existing devices.
>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

[Severity: Low]
Does the commit message match what msm_hdmi_bridge_atomic_pre_enable()
actually does?

The guard is if (!hdmi->power_on), not if (hdmi->power_on), and both
msm_hdmi_phy_init() and msm_hdmi_clk_prepare() stay inside that block
with msm_hdmi_power_on().  Because msm_hdmi_bridge_atomic_post_disable()
clears hdmi->power_on, all three steps run under the same condition.

The commit message also omits that msm_hdmi_bridge_atomic_post_disable()
moves msm_hdmi_phy_powerdown() inside if (hdmi->power_on).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-drm-msm-hd=
mi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com?part=3D4
