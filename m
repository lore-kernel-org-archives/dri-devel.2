Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA35606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 26 Dec 2026 10:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=pT+m3bnj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0248710E009;
	Sat, 26 Dec 2026 10:59:31 +0000 (UTC)
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A702B10E009
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 10:59:24 +0000 (UTC)
Received: from fencepost.gnu.org ([2001:470:142:3::e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <j@gnu.org>)
 id 1xhPUf-00027n-Tx; Sat, 26 Dec 2026 05:59:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
 s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
 From; bh=Z4m0WgTIiCNsbEbRNB/W4wSOdBan35Xdprw32PV94BA=; b=pT+m3bnjMz7aKOQXozXe
 TGKIHLeGpNE8aSQZRvvZSdd7j7iDG3nZH6sxG3KgXa/B9pzsEgBiwjcYyK+lQ8IHGiJUmRInxzbMv
 h7deKNIgQmegqCc9HzTt9dsCbq12KJbvS7XRXiFGslRQoiiqv2vZX8IJmAFB0zf69aWIjOP1bS1kn
 EeNiZ3BVXHhnvpxTunAOBtmm1JbLi0Np0OXUcyTLF3sZZzE3zzjhhxxVBBXLcG7xWKjtzZ7rjq/XB
 edGv6S71h2MKOj8DFhTZGsB09UfoYBdkv55GVci5Ak2d4NAIlbbPx1YzU5oWpay7Wn8XrI7ske66V
 naRgedrbs1lSEw==;
From: Anush V <j@gnu.org>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v6 1/3] fbcon: Keep a framebuffer's blank state in step
 with the console
In-Reply-To: <sashiko-outbox-287662@kernel.org>
Date: Sat, 26 Dec 2026 16:19:11 +0530
Message-ID: <871p741fmg.fsf@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
 <4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
 <sashiko-outbox-287662@kernel.org>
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
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: sashiko-bot@kernel.org
> Date: Thu, 24 Dec 2026 19:41:36 +0000
>
> Should the guard here check !fbcon_is_active(vc, info) instead of only
> vc->vc_mode != KD_TEXT, and avoid overwriting par->blank_state with raw
> blank when ret is non-zero?

Yes to the second part. In v7 fbcon_fb_blanked() records info->blank
only on success, including for the foreground VT. That also picks up
the value capped by fb_blank().

I'm keeping the KD_TEXT check so the console layer still sees the
request while fbcon is suspended. I tried this in QEMU with vfb.
I blanked the VT, suspended fbcon via fb1/state and wrote 0 to
fb1/blank. The write failed with EINVAL and the VT counted itself
unblanked on both versions. On resume I traced a retry of fb_blank()
from fbcon_switch() with v7. There was no retry with v6.

Anush
