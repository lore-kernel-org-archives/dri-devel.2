Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6DF606A320
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 23:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT39Funn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80AEE10E42E;
	Tue,  1 Dec 2026 23:00:37 +0000 (UTC)
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com
 [209.85.219.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 922B110E97B
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 23:00:30 +0000 (UTC)
Received: by mail-qv1-f41.google.com with SMTP id
 6a1803df08f44-9211efaca89so69307846d6.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 15:00:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796166029; cv=none;
 d=google.com; s=arc-20260327;
 b=RipvnZ43tfZ8bZAMG0P72guv+wvrtnS8HJ5URdC7oM/x6R6E6jFfGpdkA9/9eFQiQk
 QWX86MX9lr8gtLcms04HUJTftLMZhwfxCvi+jzav83lFLSbA3c/cIkvo7QHFS4C+/Q4W
 5GLIzeSZoKOf6YFotvxCAFEhoLyGUJj8pRpOD90fANuvftDTNB/XEL8jxvZMEznNttB/
 b/XHMOnx31RznoMWWcidFjACaq+QIdt50h3pD6v6ZQRIpjNHQVDTt1UqpTINfsetd75S
 6ZqKXROe+DfgUcq4XJbkpDVJAcSge67EfLxxfYezd8w6VKFHP7B9zS8+HKimLb2QKU9I
 fP/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=kZrnpi+nZGaD1FPbYGPmmhKHCQ3I+qVgVn4sdIlf4K4=;
 fh=+X1j6abvwyv8SmU4+xO8DXG48ICzGn/tltQACOXKhBk=;
 b=SFYiafZubNofaQId4+iZyYsMbY5rLFtae/UQTVDiMLdA4v3Q7XMkLFNYbVXw1tMuHj
 ikRMS+p2LSx6YWsax3Re4jOh9Yc42pc6GwFBSwhVv8qre7ROjw5RDlemudfA17TdKBJm
 2GOA05qcdv/3dDOKNr5PRB8sG82d7YVm3c9dzsoWF3zYYcSWQDTXNyhuUhzsmdyvty9T
 3iDEfMlMhu8PSP9HX5pWMl3iV07VT3bBntvqObs5bfo1WiJmjGyU06JQlbMVhODdJEy1
 jktxcCuZNA4OZq/0RygK2OysyFh+yYMN7ZY3g6YEcgZJZmHwkK7M/eM27Z3KU2cnedWW
 FNdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796166029; x=1796770829; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kZrnpi+nZGaD1FPbYGPmmhKHCQ3I+qVgVn4sdIlf4K4=;
 b=IT39FunnTyhT2HBhIZBe/ayBUYkOIrG0lSrSGJdW75BRBd4wAs55E9l0KUSE+ezlC9
 6KZK90KlyRjiYMKqv78u/WikVPds7gxL4Shk63TeYRnrsI7lYOzO7tu93wThQ/DMu9GT
 EedwlNvREVE6BK77AaR6faWrGqS+B4vQHxwAUDi4IzxugdYygyLo0I2Qz6Pg2b+msDu5
 qxhojoVfsC9B760+6IKnKa2Mn0PpvVudD67ppdoxpCRXj4TjkzamathJi15jRyJitkwV
 4kiWF3ubG3L4japPukllIuoqWvxM2JXKzgLXLzmrA+2Aj0xxKcLv/gI90kV5cM4uNB7j
 PnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796166029; x=1796770829;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kZrnpi+nZGaD1FPbYGPmmhKHCQ3I+qVgVn4sdIlf4K4=;
 b=DyVnHiMoBiBuVVAp9pecw2zYb8LEt7y/PsRcBDNhN4vy+FPx5IqGO2RH0N8nfX/ldN
 l1UGSJK0SAMCypnbrXA5fARw5ES4hYUiJIMFWrrscfA+o0GC2A1vqffQjAESiyrZDMC3
 H+A912uWAk812Z7MyoVGfCxyuxZKNrUZborZn9uWwbG07ogd48VGY03SS/ffd1aDSab+
 KxS3EtQ6vVa8OQ7kLIGq5NQVZhkvHXzQZNMz2H9OEb0eXEecW46x8Nq5/BJVIwRcQmHz
 4ddwCgH0Z9vknxKbhwBDPZGndtCyWqVVsy/t9BGjSoXpQLusqWjAJO6zdij9enPAbnzh
 G1vg==
X-Gm-Message-State: APuU4Z+2CurEe5oYzXIPKLppFNnLOBQJy/NAp4PO16dHyyzQkZkoMYCQ
 s+lX3Pjo6NGEa/LaJcYkOa7H+2hKn7caRxhVtrFIKV7n2gqZcl/ocPfl2LxRImTn+9a6b4yvf2f
 1y5PpklGq7T+awuFf/qjMZ8clQo1YLfs=
X-Gm-Gg: AZFdTZex8FjbgqMuPDKBvipUJv+5b0Qcgu+RoU1AFsMElKOEw0w1nvzTt8IFbc+LV2i
 isbBoBkBnIwJlFZ/4GeYGt7HzmGUMCZCjxUtZw6h8vV0HYknGtd8OtBhQx3VbUO0EYjQlMaADaG
 zxWHGJlIa0bPbx9409xKMgtetnyJv6WO4psxDPLNGm0cQus910V7Sd/NL8XJtQEMm0iYv+V7H6h
 OZ5arTdSWh7UaeLIYoN6kzPz3b1qefN8JfPlvLmLHfF1uQmHSWITNv89n88v/stq5AssCUrBohA
 G+c1inQdYOlNZ7NNrFdrXOE3wjJYsFDHtG+Nd2k3Af9vJzwyNM79OMVELeHSFIZpLAaj4ln7Xoj
 5RlgHYMisMb/EbGP/qltOIZloRZTQfWCjVxtO6OMBT7HU8RswFPQv+CKghxzSS9FmtLQ7UPF+2C
 P7jKN6sLcbqEC9RmKVNxg0zpRJkGdYI3RVA+CUKQk8Q5+FbjdaEp9E5MctOJ6ezA==
X-Received: by 2002:a05:6214:4704:b0:921:21ed:f9d5 with SMTP id
 6a1803df08f44-92134af8629mr617016156d6.38.1796166029135; Tue, 01 Dec 2026
 15:00:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dave Airlie <airlied@gmail.com>
Date: Wed, 2 Dec 2026 09:00:17 +1000
X-Gm-Features: Aa3M54oRZX6F7TZ42lLVMSpAQRpCH0Z0-foqvzLfGKJ6OpEfs_8C9ywLXh4_aFQ
Message-ID: <CAPM=9tw16-6bUtVJuZ=cQotNsib26SM7FDUyFgwztbEBPkDo4Q@mail.gmail.com>
Subject: [git pull] drm fix for 7.4-rc6
To: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>
Cc: dri-devel <dri-devel@lists.freedesktop.org>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Linus,

out of band pull request for an i915 rcu fix that I want to get into
stable, so let's just make it get there faster.

Dave.

drm-fixes-2026-12-02:
drm/i915 fix for 7.4-rc6

i915:
- use rcu to free vma
The following changes since commit fe6ff8d5d675c01793b9f051d16055dd4aa75244:

  Linux 7.4-rc5 (2026-11-29 14:20:14 -0800)

are available in the Git repository at:

  https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-02

for you to fetch changes up to 4cd3c5bdf16789fc8c8736ed1a1a645b8cecb3b6:

  i915/vma: use kfree_rcu to make sure vma are freed after a rcu grace
period (2026-12-02 08:53:56 +1000)

----------------------------------------------------------------
drm/i915 fix for 7.4-rc6

i915:
- use rcu to free vma

----------------------------------------------------------------
Dave Airlie (1):
      i915/vma: use kfree_rcu to make sure vma are freed after a rcu
grace period

 drivers/gpu/drm/i915/i915_vma.c       | 2 +-
 drivers/gpu/drm/i915/i915_vma_types.h | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)
