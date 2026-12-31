Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C02606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thelittleman.net header.i=@thelittleman.net header.a=rsa-sha256 header.s=20140415-thelittleman header.b=oue4LQxN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7833310EC71;
	Sat,  2 Jan 2027 10:51:42 +0000 (UTC)
Received: from mail.thelittleman.net (mail.thelittleman.net [91.99.148.243])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5041E10E663;
 Thu, 31 Dec 2026 18:28:25 +0000 (UTC)
Received: from mail.thelittleman.net (localhost [127.0.0.1])
 by mail.thelittleman.net (Postfix) with ESMTPSA id B07085F484;
 Thu, 31 Dec 2026 18:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thelittleman.net;
 s=20140415-thelittleman; t=1798741703;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=4fZdBv1XTvyD5wkrzhGRhjT+b7fcytDicR33Z/i4rIA=;
 b=oue4LQxN4wsxEbRTdu7MJVO0Gy9m6VjMN5xE57NE+KkwbMDVsNdDovY3hmHZYAJhZGldHv
 aaR3vPPrCrGJ38k2UZTubCnJRFNSYDd7d0CVwPgkbv+PGYsNutUu0p5i1Q3Beb7E4cXk8t
 eJ6fQIjr3F9Cq4iCa/9Duid15QhjAL0=
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 12:28:23 -0600
From: "David R. Hedges" <linuxdev844@thelittleman.net>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, Lyude
 Paul <lyude.paul@maintainer.cc>, Danilo Krummrich <dakr@kernel.org>
Subject: Re: [PATCH v2 2/6] drm/nouveau/kms/nv50-: reject DP modesets the link
 can't carry
In-Reply-To: <sashiko-outbox-292085@kernel.org>
References: <20261229-nouveau-dp-relink-v2-0-7dd29fe01bb8@thelittleman.net>
 <20261229-nouveau-dp-relink-v2-2-7dd29fe01bb8@thelittleman.net>
 <sashiko-outbox-292085@kernel.org>
Message-ID: <02d7a70da3d3924d7afda4afd295d6f2@thelittleman.net>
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

On 2026-12-29 08:52 +0000, sashiko-bot@kernel.org wrote:

> Can mode->clock * asyh->or.bpc * 3 overflow 32-bit int and bypass this
> check?

It looks like it can -- for a mode clock above about 70 GHz -- but that
isn't new: the loop this patch changes did the same multiplication,
and nouveau_dp_train(), nv50_sor_dp_watermark_sst() and the head
code have the same 32-bit arithmetic. nouveau has no encoder or CRTC
mode_valid that would bound the clock of a mode userspace supplies,
which seems the better thing to fix, in a patch of its own rather
than in this series.

> Can this reject plain DPMS commits on PIOR DP outputs?

Yes. nv50_outp_atomic_check_view() compares the adjusted mode, whose
clock nv50_pior_atomic_check() doubled, with the mode, and so flags a
mode change on every commit through a PIOR. In v3, I'll set it to decide
whether the commit is a modeset before nv50_outp_atomic_check_view()
runs. That every DPMS on through a PIOR ends up as a full modeset
is older, and I'm leaving it alone.
