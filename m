Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A5D606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MQlu52fP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51FCF10E415;
	Mon, 28 Dec 2026 17:49:59 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 097C610F117
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:49:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id AFDE843927;
 Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328FE1F000DC;
 Mon, 28 Dec 2026 17:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798480193;
 bh=+3I6Ja4xCHEBWlg1BiiqT3x8pYLJuWNARMHhx6vHD8c=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=MQlu52fPZ4A2c0qNV+JbjPbLtl6Tcy1PYMLxCbQBk6zndjoqrxF79jE0oP4NyECXf
 Zi1BCgzNL2dJgkwX2XCkInCdsTuS9VsqT4Ul6iXN+M/ZEJNBu1697+bSOXq1xusKDL
 087xk8hnlR5cENzz59tKi+eGOdu349c6YX87yxS9fb8lSnzGWq5o4h21P5IPnYpaxG
 mcvOfAHdsPQAsxxBb1VxuOy790z0lHPuQXSPtGpHvp3Gliqh671TCSocfZTMdBEM6h
 BsfKZ8vCUlZyBkexSTvM7hHviMwTjRxedemLxH4wpNMpC/+8w0puKVSoCoUSaWYV9/
 mvqHRb05RipCQ==
Message-ID: <sashiko-outbox-290692@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/11] drm/meson: dw-hdmi: Use the generic PHY
 framework for the HDMI TX PHY
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org,
 vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-8-69cab331c28c@aliel.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 17:49:52 +0000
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/meson: commit message claims named hdmi PHY lookup instead
  of unnamed
--

commit 8d0872825b4c2dc2c09e2d60e1a2a6142ddcd5b4
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

drm/meson: dw-hdmi: Use the generic PHY framework for the HDMI TX PHY

This commit converts meson_dw_hdmi to use the generic PHY framework for the
HDMI TX PHY, with a legacy fallback when the device tree omits "phys", and
adjusts suspend/resume ordering for the PHY lifecycle.

> The "hdmi" PHY is looked up through the "phys" property of the HDMI TX
> node.

[Severity: Low]
Is the "hdmi" wording here accurate?  Quoting "hdmi" suggests a named
phy-names lookup, whereas meson_dw_hdmi_bind() passes NULL to
devm_phy_optional_get() and the DT binding defines a single unnamed
phys entry with no phy-names property.

Dropping the quotes around hdmi, or clarifying that an unnamed PHY is
looked up via phys, would match the code and binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D8
