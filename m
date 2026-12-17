Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 720DA606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ny3MOG8K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C1A67113062;
	Thu, 17 Dec 2026 13:18:53 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 652EA113060
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 13:18:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1FE4141FC5;
 Thu, 17 Dec 2026 13:18:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46331F00936;
 Thu, 17 Dec 2026 13:18:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797513527;
 bh=ACCzWQZSV5nbUyC3IlpRvt3/Kgr2eff6z2gqNMXNylA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=ny3MOG8KYECdbpaafIgoddHG+9hQtgMsWASetVjEmKnzgDdPFeAsvghUtwrrln3NS
 JSygkwNIxq1pUt80uv+SJBhTB2L0P1nZ11spZ+gVZjOVhN1l7lS5sM22p+ief+e7BF
 vDTG35/YQ3uAJH4gaNN5U/Mdv8FBEhpy5uPLDVKD9OrYC8eq4io7eyOG3fd7AiCPNW
 3VyljA+diExjtOwn20gibgcZo4BaprsRTLHrllYFjv9Mguxm3NZqA/9hbAMi4GKHqg
 rRhB20c0kgwHppaW3179gMMVE+Of6Dipy5PZUSjjoXx6AWr87fAEbV3j6g0mnd5d8v
 fBwy73a3U86TQ==
Message-ID: <sashiko-outbox-275323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/24] drm/connector: Remove drmm_connector_hdmi_ini2()
To: "Cristian Ciocaltea" <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-6-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-6-3e838d2231b2@collabora.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:18:46 +0000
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/connector: commit message misspells
  drmm_connector_hdmi_ini2()
--

commit ea44131d580d99745deb0b375076fbd1eb2ed68b
Author: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

drm/connector: Remove drmm_connector_hdmi_ini2()

This commit removes the transitional drmm_connector_hdmi_ini2() helper
along with its declaration, EXPORT_SYMBOL(), and kernel-doc.

> All callers have been converted to the new drmm_connector_hdmi_init()
> signature, so drop the transitional drmm_connector_hdmi_init2() helper
> along with its declaration, EXPORT_SYMBOL() and kernel-doc.

[Severity: Low]
The removed helper is named drmm_connector_hdmi_ini2(), not
drmm_connector_hdmi_init2().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-drm-conn-h=
dmi-cleanup-v3-0-3e838d2231b2@collabora.com?part=3D6
