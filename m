Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97982606A681
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 11:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7EpR9LL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 071C710E659;
	Tue,  8 Dec 2026 11:30:56 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90A8210E659
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 11:30:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 14B1E62552;
 Tue,  8 Dec 2026 11:30:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB30D1F00936;
 Tue,  8 Dec 2026 11:30:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796729448;
 bh=sNYxnNXa/XDY7OADNyGngCDEP2om8TrWhy0CfgApR2M=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=E7EpR9LLVCcCPEKE5rXVixEuZn8AHmu11RMqZ1BnSfUJwWltNfDcHtqmKXxJCrcY8
 wHHsxVqgQoudxyEAGnTLIOmfQ9yEMk1YqkNsOCBxV8NzboIRteoObkdbfhEv5yQOw4
 HcG8TWUoXrXzr3uHtDx6uTyf9th3FDJ5nBVraaNwE41qGt7xpy4HyH/Nf0bmgxpbHM
 cJpdN4S1Pi/cfnq3bXJj0It4/cr3hguvzmR+3awGYaQcLs3RF/jJakMXmhK1uC3MdC
 845OazJnNb8745/F1ux7hukB50jSylGbgfDUnnGOOVlzbArDSGtkfW+OaEIeeR5stB
 w3lv0QgcEcEjQ==
Message-ID: <sashiko-outbox-256282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 01/31] drm/msm/dp: skip sink requests while the
 mainlink clocks are off
To: "Yongxing Mou" <yongxing.mou@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261208-msm-dp-mst-v10-1-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
 <20261208-msm-dp-mst-v10-1-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:30:48 +0000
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: inaccurate register and MST claims in commit message
--

commit f39487e82fb6a7f8f21aec6d512bc6aea160e9bb
Author: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

drm/msm/dp: skip sink requests while the mainlink clocks are off

This commit returns early from msm_dp_ctrl_handle_sink_request() when the
mainlink clocks are off to avoid accessing unclocked mainlink registers on
the IRQ_HPD path.

> msm_dp_ctrl_handle_sink_request() programs REG_DP_STATE_CTRL from all
> three of its branches:
>
>   DP_TEST_LINK_PHY_TEST_PATTERN -> msm_dp_ctrl_process_phy_test_request()
>                                    -> msm_dp_ctrl_off_link()

[ ... ]

> Everything else reachable from the IRQ_HPD path - the MST ESI handling,
> msm_dp_display_process_hpd_high() and the video pattern test response -
> only talks to the sink over AUX and keeps working as before.

[Severity: Low]
Are these two details in the commit message accurate for this commit?

msm_dp_ctrl_off_link() does not access REG_DP_STATE_CTRL; it calls
msm_dp_ctrl_mainlink_disable() to access REG_DP_MAINLINK_CTRL (also in
the mainlink clock domain).  REG_DP_STATE_CTRL is only written later in
msm_dp_ctrl_send_phy_pattern() after msm_dp_ctrl_on_link() turns them on.

Also, msm_dp_irq_hpd_handle() has no MST ESI handling at this commit;
that is only added later in commit "drm/msm/dp: add HPD callback for dp
MST" and will not exist in stable trees where this patch is backported.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-msm-dp-mst=
-v10-0-22c4606f51ac@oss.qualcomm.com?part=3D1
