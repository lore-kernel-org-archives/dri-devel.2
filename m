Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB95606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y6tdJaq6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E38B10FD81;
	Tue, 15 Dec 2026 10:46:50 +0000 (UTC)
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com
 [74.125.224.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70A3410FD85
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:46:44 +0000 (UTC)
Received: by mail-yx1-f45.google.com with SMTP id
 956f58d0204a3-67990a45e02so617293d50.3
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 02:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331603; cv=none;
 d=google.com; s=arc-20260327;
 b=R4MfNYBflyVw5hqpC9ecw0mZzUK/2rj+NA6kamBHI9BlJQMJGe+3DMBWlClU88ioO2
 3N2g0shnEzLtKojVC8mkO7a0+cGjASUCoLYrlUCSrCA/P578++++2OHJ/KiChRPPz6hs
 Ev38ARTqcr9qHx5z6D4kKlli6x/jh7ELJFaZPwvc99MOofxGs9jhAaM7ES8xQ9TvhPca
 8q6fNcfYvRgHaskFGFmJ2Vp2wXIXe26bmLqiPWILlflYL8S4ONEi3r41/ZqiXUVFBBpV
 T+ncKktQKRhWxMLLCA42qB8Tq65r7YCqSvDNLEtPymimZrUUo2pEDYL/a8An6kJbTBLx
 uILQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
 fh=XXAKzJ+6O1AWBaKbQcaAwaWLUCSf7vSH+4NwuXksm7g=;
 b=LtnjluNPFMYTr22rD3DXN9i5tEIAq+WCMcbgLOUuibdWo64CkYEDb++fOfX+TwjDdr
 pXRD1mBI7JIgdzxFa7tEAI3Juc6yWZ8zlPre6WGVx5pl6TOcXjCAFw7vAMK/7dDN0arm
 bn++wA8pVz5b+HQ8wsif4bBrUsQksLPVlY4zvgdDzJrwvJY43zCq0/mw3vsTFxjorBy6
 BXBSCA2JsMEa4Un2I+Z8ysbzWzCjEElyIGgmYqIIVS/KiFJKoLjd1bjJhQBEJny9l/GC
 sCR8v+s7lAGyxmKHnw/X3rfpY+dKsq/WNEHaiCRjS9fEJ/Qkdn5sSJRLL0s9DvlzWQEb
 MWDg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797331603; x=1797936403; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
 b=y6tdJaq6KoAew/lSEz0eCz+A077r0IekbpfhWwMg4WbY+ujaIoXtGvQZqVjhXf57qW
 5Lw6uqBg4bPaqiw4WhlMCz9blr08pJJdRCLHJ2BRjcqDi08+yEoYgUBY/m/8QcCYTO/8
 +BPgeZYAwfHWgIPv/V7k0siudrJZ5Tp7VBgAex1meKDLP8BcPlDugDvrmDPm6cRxIrRD
 M1xKW91uO2fEcV22bngaxsox3Ipyyz3qLl1/gGb+jAJqzsOmT7tGXjbry7yGuNlhFNdf
 6SPpyQDl9AF9dRBHoyq58EwTCy9VFOvnbkPT5eK5csXWIuR0GH/VoQlFII9o0F/17vPV
 IV7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797331603; x=1797936403;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
 b=rPCsGB9X4cAPMuWynWaBTXJiiZgs/4WLTS3pMMriwLSNNZRyhcwHav3dseYL3jdQwI
 SJtx40YJPBA3bvomfOsbusZGinuNqWi09YFX3ibGxkkSOA/x6qjaWko6U647SnPvwfPR
 YYqjj+7Bmd0FFWruFmgHiT4HRc1Kic+30qi9Y35dRWke5oOKO9NE/4yqFC2qTREi6dJ7
 BesBfYODGBWNAKtaXswdvLf8W8G9Vzlrrhfffl1DFMCTKJ5uP+cI7BFBJ9oZlMCaEpmi
 jma5YQZpwepxR8uFw3SUvpDaToCbEcVmKZlYLgP4r9HICZrMEy2g6KozFWekvscfZGoz
 6cIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFThf+zAYW7nV3nLODXOPHJN8JxWOxFd4z62irikmQxw7Gu1kdLkVVArXvxsJMKPsUNiGBMsIXK/1k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFZrdzyBX5nbawCAR7sboKUt4rZV7iKRKMDjL+b36wjOEkOTXEJ
 wr/yYquj9ndf5GVgeJMnqQufqTlqsN9CxAGBV53IKIAtSf+T5jtboKwnkTAw2j7/nuECMHeDhTu
 rGvysyrU5B/TjXKXEt04Iz5zNi09Q9LU=
X-Gm-Gg: AZFdTZcX2AuxQyMLn+gZYqQ8RL1Pz978zSPl/AuzroicNjvmD9/KnqmX0Pb99YAWFq7
 qoB0QmItB5smVHRAPK7si0OHW4D5orZ68oKOJvOol89tEN6Ndr0KtX0hryrvE/Xigs3Q59s7HvI
 +ct2cYWAG1NROg8CErfFd3a6frhL84n0i6150YtET03wK4gCT1E30Bzz+GH2QE2d0h0vYr96LL+
 xGBockuc42Wi4TQfC7gpzT/pH7KXsmvqIMwC7Z25O/4LymikB6pTrfxG1Cv4vFtLUBb7PH9JyEx
 /2sYTfWqB9BcMpZuc+4u6srFx2yoKpyP2AnJc0BVoNu9ryLKTeHDzdXmHsQk1Z1tkqvJPQZcmt8
 6dE7paSMiGEIBv8ZSQ0ofkvbQqFHK5r8fbRz8pN2+oLYpDC2lpIaX+Xrif8nCLUVKL6+q/XVVy/
 h6l1p7q8VSoIH3apE=
X-Received: by 2002:a53:da42:0:b0:67d:a3f0:7d98 with SMTP id
 956f58d0204a3-68093d711d9mr565019d50.81.1797331603304; Tue, 15 Dec 2026
 02:46:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
 <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
In-Reply-To: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Tue, 15 Dec 2026 19:46:32 +0900
X-Gm-Features: Aa3M54orxetobHLGsyvjZvCwpTKVZOnklcqOwd1Yq_n8zDtvqw5rTl-npc3YnqE
Message-ID: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in
 pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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

On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> w=
rote:
>
> Sashiko's review raised two points.
>
> Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as i=
s.
>
> Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the S=
W
> cleanup drops the GEM reference while the PTEs are still live, so the pag=
es
> could be freed under the GPU.
>
> A proper fix (an unmap that cannot fail) looks hard, and I don't know how
> long it would take. Until then, I think we have to accept one of these tw=
o
> on failure:
>  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
>  - free in SW as v2 does: less leak, but a possible UAF.

Looking at it again, I think an unmap_all() that cannot fail is feasible.
I'll send a new patch.

> I believe either is better than the hang we have today. Which would you
> prefer?


--=20
Thanks,
Gyeyoung
