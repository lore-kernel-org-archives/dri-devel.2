Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BEC606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 11:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=r9+RWAQW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1425D10EE0B;
	Mon, 28 Dec 2026 11:41:28 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB7E110EE0B
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:41:21 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xi96N-0007vz-Kc; Mon, 28 Dec 2026 06:41:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=lzFS6KIgSjW1yVS9zEfrSRLdpiL7IG40MKeE/QVJmSc=; b=r9+RWAQW0nRgzyj3WpVG
 YMXcaHwBd0i7IDa4/t99qzA21f9nYJTO3Dk8211qGQ4N6KVVUmLddL1C7I3Lu2w6D/XvyVcR7XhFE
 jW/qR5jc2OjTj11LFBtOkobKME0PDFOE0JQUmtVfPYBBxwOTNPqy36H044OGZqM3otP3Ef6ogJJTd
 alOggkRh80Hv2WRRInPhu2N5129YrxlWqSshGRWLdbV3DUSavshGFpxyHBukbHyjqOv7hNZRzjZi8
 arZF6BIhsn11NTKuN+bG378ocUaUD71DbLc1G1n7aALpCJjtIG3j4tLyEZ0cSABNfqqpDB2LYjJ4e
 9766L0API0ajTQ==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v7 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
In-Reply-To: <sashiko-outbox-288842@kernel.org>
Date: Mon, 28 Dec 2026 17:11:04 +0530
Message-ID: <875wwdbpkf.fsf@gnu.org>
References: <cover.1798282399.git.j@gnu.org>
 <264634545fd15ac5d96b85317920ed79b474e3cb.1798282399.git.j@gnu.org>
 <sashiko-outbox-288842@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Sat, 26 Dec 2026 11:31:04 +0000
>
> Can skipping the fb_helper->dpms_mode reset on a failed forced commit leave
> remaining displays dark after a delayed hotplug?

Yes, if fbdev was already blanked: the delayed hotplug's restore then
commits the re-probed outputs inactive.

v8 will set dpms_mode to DRM_MODE_DPMS_ON after every forced restore,
whether or not the commit succeeds. That also covers a hotplug that isn't
delayed: MST unregisters the connector before sending it, so a forced
restore in between can fail with delayed_hotplug unset. It's the rule patch 2
already follows for a blank a DRM master keeps from being committed:
record the request, and let the next restore apply it.

Anush
