Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CFA606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=EuFsi8t4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C24E10EAAD;
	Sat,  2 Jan 2027 10:48:16 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D337310E5F1;
 Thu, 31 Dec 2026 19:20:02 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id 4F1AF60FC0;
 Thu, 31 Dec 2026 19:20:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798744801;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=uMADACSJte7+GYHz/rtTlF9OSX1yGtZLeOLgWbjhP3Y=;
 b=EuFsi8t4MreYe7xd6CTKRuvgw4jlGWdeCMMlqD4S6kgFnsx4mUCYPVxGtu+9zZwUNMlkli
 ouhBwGbn73vvyc4sBoyqbY1dAkf0z67K7IqON3pFlh1Hw2hsaEwpcrRSx0xhPesdh8xxZQ
 61hVtQ+TUt+PoXyEDNXt0gxZ5m5Y5Po=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 13:20:01 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 6/6] drm/nouveau/dp: restart an active link when the
 sink reasserts HPD
In-Reply-To: <sashiko-outbox-292086@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-6-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292086@kernel.org>
Message-ID: <1fb998ad4ad3ac6873cc87c793b75106@thelittleman.net>
X-Sender: linuxdev844@thelittleman.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-29 08:59 +0000, sashiko-bot@kernel.org wrote:

> Can jiffies keep relink suppressed after an S3 suspend?

Fair. v3 uses ktime_get_boottime_ns(), so time spent suspended counts
as quiet and nothing wraps, and stops counting once the limit has been
reached.

> Can drm_atomic_helper_reset_crtc() be called on an inherited firmware 
> CRTC
> state with mode_blob NULL and mode zeroed?

Yes, thanks. nv50_display_read_hw_or_state() leaves the CRTC active
with no mode, and this patch reaches the restart on a plug or unplug
before the first modeset. With nouveau's default atomic driver that
trips the WARN in drm_atomic_crtc_check(), and with nouveau.atomic=0
it divides by zero in nv50_head_atomic_check_mode(). v3 doesn't
restart a CRTC that has no mode_blob.

> Should DRM_MODE_CONNECTOR_eDP be excluded from setting modeset here?

nouveau only switches an eDP panel's power along with AUX power, when
detecting it, so I don't expect a loop, but an extra restart after
resume is plausible, and I have no eDP panel to test with. v3 leaves
eDP out of the restart on plug and unplug; the IRQ_HPD link check
still covers it.

> Can stale pre-suspend PLUG/UNPLUG bits in nv_connector->hpd_pending
> trigger an extra link restart on resume?

Yes. v3 clears the connectors' pending events in nouveau_display_fini()
on system suspend. The resume reprobes every connector anyway, and v3
of the fixes series makes sure an IRQ_HPD can't cut that reprobe short.
