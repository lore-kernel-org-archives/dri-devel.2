Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA928606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQoQJ+Gw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 842AE10EA3B;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F22F10E2DA
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 12:26:56 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so2202643f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798201615; cv=none;
 d=google.com; s=arc-20260327;
 b=eeVtJtk+bdJ9vVL0xTsS24eMlc6bXjtBXnTs5xwQQRPR9BGHrM1TwJ4ybyj0e9z+9/
 WCU5Sco7Nlua97vJ64ji8k3XRQbOWMuvLMyZG9xWpnCvGH9ebv474lvCUVEd+ycsYwZT
 7c7Vrt3oVw0B64/6NfG26f+9B0u09z3t+WCAR7SSv8Uj6khGvFMjY+E2VM45MhyKZ9r4
 G3gEsVH3kFk85zeiUzU/05+To1DKlP6PPd8EhD1JJs1K8GxOU3rmSsduZTvcZaHRqlND
 nmcuKP0RvQpgiZYEzp0Tz+Iw5cwmLZNGzGsCDcr8LhWd/9eNdSIQumxqBFFM80dXaqZ4
 yFlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 fh=TxNqCQfZkSJzJ7+koIv82dSUCuKxjUSMaACzFDJY5KI=;
 b=qv4RZ0BsTN8HPrXy5hN6jOCvG7J4ZPF2RV88mwRtnvRccpQrPAFk+dgaeOrBmDSZom
 4oziwZ8KUkWx0RZTKe5eJG6RO3wZ4Kmi97C5hPK4awmpv1ueH8p3MxiKUB95TsVTSlzA
 51fU27c+2PPGqsJRevYiWPvJp/7ilh5hhhGOo+Uu2MlvsNlJ5RE4i8izhfkR0XZeklxV
 DQ45x86aL6afzf7hC3LW5yVcv7vqMAqwe3PDAAVfDOyJoQ8ouKGqnis/N7NdklSh9OrG
 GVow1I4hEE0j2egqHcLo6sKYBRb6HnXKcGyTVwkQmuGclzlxmWiGEb+HX1J2BnIAbNNZ
 8l3g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798201615; x=1798806415; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 b=rQoQJ+Gw35lopAAcRntqs+hpruytY4kIEk1EXM6fnTF4WMMlhFHUgQSUKCAtgfdPcT
 Sj6MW77uxe7bzEHNSbg0CYPn9vh8A54ZHUKDQbK356CZtU/rTS4Uml4gTKMKqR3kq74w
 YAZU0twW4L3lVGJNKXAGU8ruQkvPeV6tq0hvvUyLElMZ3GF+PJCjhec5MDWnzDIQYM/x
 uYh2ZmIlQ7VaT6cFMwufl2ipqjOu8zadTFqL/GeOnNCWZ1/sqY0usqotjmZ2uKja6IlT
 z8HWOVFy8hA/UCVWXDPuEQMIzt56UN6Gzw8U/O35pb9NX45/X+b1d5yEVeKhQ99bxNB/
 j3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798201615; x=1798806415;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 b=kK5/YHYh6fBGzsI3p/KP63j9zMTMV3vLpcWZlXR5AxAYmZzGN7fiJG59Ne/XcTHwAb
 socHe0P2YaJwwbdgutwsOsFilwtOWSM3bM0fEdeOTxYhvwCmiGzDJ97Gd4LUEO1CELk4
 ykFfEoHx8MR/9+BQphgrvDF31xtGVhOUIffzdSXs70csDZ266F7aVmm1+z8X72EQbXY9
 DWntqzmbACri8hUulZBZ5lOD4BjWF3WyufWhppDZ2Uf1t398ky9vEz1Co1GSE6Jo5zb9
 v5ZCRfdGHoOyAMZZTUU71N7pfYW9Nrucxo2i+vsBQuoRqflD7+AsK8A0VpQgNv9ZOrsK
 K3ew==
X-Forwarded-Encrypted: i=1;
 AL+hErFIAL3RCHnVmkZYtfRLMFt6i5xih9IJ3TfDK9dLg6D4pZq4m4BAS5fVhPTXuRMoZjRzficwgYjcDtw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHO9MvKAq2ch9zcFlPEVBUrcr+CwxwNogMwxNFmsc5fSLMZvTPA
 osrCaknTdyplw/MLUYJS7mWrhn/dM+iUTa17CzjykQXC59FMwnsxz057qrfEJoVLt5tDaZsVq7M
 m1XclWy7xZ+gH8Rz94C1w15lVjh8EOcE=
X-Gm-Gg: AZFdTZcBOVQqrn/Xw+ab2nIgK2kAaldrRzywnGGbyZdXchZiW89QiVzin6VQ0XlBeCL
 Ng6CYcJaPSX5pS4NdHuJauOcPnFeI2T3vqhbKe6mm/zkbRGx7lojaMiF6Hscb5RtyBClE8iRN3R
 zVmX649MOh5dxuS5Ool9PQ3Cf+JOQ63QMHYC+80/rUl93L8QJjZhHCSjinrslx/hmR7ePoOXNuF
 1+kn8kV65AJXjWhsFG2BBqCrimmJ0yjXT+isthp2jyfg0rzIMdPMqjgh4ebjrd7RL8xkur+fFUw
 T8XKlTrbRKtmcK/+7SXRTYM06LkxjlvgMW23N1cyfNnqpfdYUlHJvsqmXpkHos7i4M+mWgMjgJm
 5ixCb2DQdPWuuZYf0DRmMgyO0wbaHFHC5FcBG+Ngg+/6LN6/t4II6fu7aClprNBxH9KBSQxcBoB
 dYUMcbW663YdPP6pQ=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id
 ffacd0b85a97d-4f15b8370e1mr2107162f8f.6.1798201614528; Fri, 25 Dec 2026
 04:26:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
 <sashiko-outbox-288127@kernel.org>
In-Reply-To: <sashiko-outbox-288127@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Fri, 25 Dec 2026 13:26:43 +0100
X-Gm-Features: Aa3M54qFvWRvUJzXyVt1P9h_oK-H7XH5MQVo4GBzeo8cNUDM3bDHySw16nY2BtY
Message-ID: <CADpv5=3ZCLmo-R=w346VB3Cu2Fz0d=OdjKS7ZrsST=8_t_Xmpg@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should list->bo_list_mutex be acquired interruptibly here?

Right, the wait was interruptible before this patch. I'll use
mutex_lock_interruptible() in v2.

I'll wait for other comments before sending it, moving the fields into
the parser would make the mutex unnecessary.
