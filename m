Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881F4606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:48:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=TzckgRbn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56EBF10EA8F;
	Sat,  2 Jan 2027 10:48:11 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB25110E533;
 Thu, 31 Dec 2026 18:14:06 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id 47D395F541;
 Thu, 31 Dec 2026 18:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798740311;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=qT1NmHXEK9VET2m49Op9WsChOdb6ZN876vlDMSi0hYc=;
 b=TzckgRbnhd8pGsx1kolEg71gYUnRp7IZGMKIhWHr7bbqyiOyyNPImhBnqWPVyN/q3koZ43
 ryPeyKjQtT/p/SI3w7D7TBlTv/L/oIixcumeiwf83P1C9H/3HkQzquuo53L56pU1iI2ImS
 NyLDfC0AZxnb4TwLaVGil/9bd3KZi6Y=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:05:11 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 5/6] drm/nouveau: don't drop HPD events while the HPD
 worker is pending
In-Reply-To: <sashiko-outbox-292057@kernel.org>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
 <20261229-nouveau-dp-fixes-v2-5-bd8c7074ad9e@thelittleman.net>
 <sashiko-outbox-292057@kernel.org>
Message-ID: <c8caacc0871bc7680aab20d213a2279d@thelittleman.net>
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

On 2026-12-29 08:31 +0000, sashiko-bot@kernel.org wrote:

> Can an IRQ_HPD arriving behind a pending plug or unplug event now drop
> hotplug detection at this commit?

Yes. At this commit, a plug followed by an IRQ_HPD leaves both bits
pending and the worker takes the link check shortcut, where before the
IRQ_HPD was dropped and the plug detected. Patch 6 doesn't depend on
this one, as nouveau_dp_irq() already reports a sink count change as
IRQ plus PLUG, so I'll swap the two in v3.

> Can an IRQ_HPD after resume now cancel the full connector reprobe
> requested by nouveau_display_hpd_resume()?

Yes, and part of it is older than this patch. The connector events
are allowed again in nouveau_display_init(), before
drm_atomic_helper_resume() trains the links, so an IRQ_HPD raised
during the resume modeset already turned the reprobe into a link
check. This patch extends that to anything that arrives before the
worker runs.

I'm adding a patch in v3, ahead of this one, in which
nouveau_display_hpd_resume() sets a flag that the worker takes along
with drm->hpd_pending. On that run, the worker runs connector
detection for every connector, after the link check, if an IRQ_HPD is
pending. I didn't use the plug or unplug bits for this: the
follow-up series [1] restarts an active DP link on those, which would
add a restart to every resume.

[1] 
https://lore.kernel.org/r/20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net
