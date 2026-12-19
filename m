Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B244606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl9BsSI6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90D6910E1F0;
	Sat, 19 Dec 2026 09:53:33 +0000 (UTC)
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com
 [74.125.224.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C26310E43E
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 09:53:27 +0000 (UTC)
Received: by mail-yx1-f53.google.com with SMTP id
 956f58d0204a3-681d7999c8aso257384d50.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 01:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797674006; cv=none;
 d=google.com; s=arc-20260327;
 b=mBaINTlGCGI3R/B3+hvp5VSMjJGV3vFRfLx0+v9tIFd8Xx9lUGPbv/WgrG3m0DUJrG
 WU6e2os/z4ZjfV2k6e31+vkiPxOqSdap+chYvxujHWwBgBdGqFW5Tne2lSzUvseYbG9j
 GIwX319pjvRzGtJ2OjuQT1cg/pfifsBIpAFUycHNyeHINXKA60HDUrhy6ePIApjOZwL0
 JJh4F7fz0u0GAJARg+44XRQFYuRsYNdZjBXEuLnneS5gwnqSgF7srqCrbIVAlXBGLRZc
 rql2uXjaVgD4g/UYnapUBsGODHbCU/Fb8GQeNXUC13eWFgkMpU/lRwBy0vT5OK2iuT73
 fRKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
 fh=UnuuVxtCK3QnTL3ycQ32AH4imYXDLpWkm5Gk0accUXU=;
 b=Kqc/R9cz1Bt5dlmajNTxH9vHPoFOpTnU15DGhKqkyswCiNviqYpwHxLHiIpJ46Ye6m
 mKwkrwEaz4fjQTfG/Lu4YAVOqu6aU0yrJfuanfEc3GbusMHs2jWji0SrA1gYxT5GPd5V
 jGkdul5jJWTpC6gT7Ci3dVOk2o9MQgMSGPpGzo4Jf7oebonpUDeWaSB5xs687qRlsjLK
 GjxU6l2jxSAz308asmalcrNUgRflMPSiUJlmL4fIXTsqJT+ntQB2hGRwc0VxLoPFp95q
 lsnDB2s1b69HN3tubK1XK4ylqzeaEoqD+l2Vk/LNPBTNbbEAEEi1ydVo5osewolsiryo
 zs0w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797674006; x=1798278806; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
 b=Wl9BsSI6cSyJhvjDGfULoh5ICQtsTXS0bBToUCEMqWq2C1tzQ1DKmJ5jq6Ac2EePQ2
 s+2UJRUbMmXHyl35YmXxisAAbsadac0sZVE3/L6X+66o4kRDe0hKW0Izp2ENkMVDkoPf
 KdMlPprzbwLRRRe1s46VhvDSzyVRLfM0CERuiXN68T1LoZT9UCMhnuyenV9LjQJaqsgD
 5msn00LP/wdYbNECOlVfB6FitDk8I60XLUihJ0MBnFhrS+FNFAKXgjjwdwOxEcRbbnSs
 uhgheK+yOi7ebhbi597ZJ+vrNIXH+tv6mx/XavMEPx3G5J3+l3RZc88AP+cLNjSsnXq8
 jsGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797674006; x=1798278806;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Gp6hyhl5i9+RjvDNykVJlpaRWy3DpWQS28dynLBxkrs=;
 b=hOMvwomK+cz7b/NKPmEp82NNJDh13QE+jW+VIK2DSjx/Eg/EEy+nu4W55TCvAjOQIO
 Bf1zNUqx+Yrwc6c8o7dvUEtE4iJv/CR3aXDlq3yFJ+Sy26Jd7hUnpf9D8x/oTynjqLqx
 Pfpubk8kWWmJ1Q6sCRcIShHTJBvOfWQYGksSCJQiBmJqHB54MEvNHZb8Cpli9DpXXhOp
 +XOnQ2PX834ilHJEyHT00Got0XGO2t9/3hCoeksenEX1uSR0ByKET5foKRuCPyV+snUo
 707KcpzNXI9/iNTN4B4HMxVG1ygTgXzyVMtxQ+TF6Hk4n1hklBWlYHxslutPQG28l+nV
 ODwg==
X-Forwarded-Encrypted: i=1;
 AL+hErEmuB6621FlWUISYkKEWHSHvIJ7l43gt+768tChkJfPCE5oTpeFxby7hTAWdurAtIRYs4yoFUD8EXA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlZiQEwcDI+tQe7T35FkIYJ7wtTPr5COyVId8OZUc/Im/cqLtx
 7l/6vLpzpvbquRC37UQ0AbUbXEm/XQpO8/agM0CFh/97ZXlxKWkq88wxQobmppqDkNXBSmiCMsf
 mYt7cOsr36hCt5xLVxbd9kMw0SuWVXtA=
X-Gm-Gg: AZFdTZcnJwrZQJEcx5JacB7haNCf0EUh2vI9rfVQ8XVPf3yNK3Pv3m9DPAUWSyUZ/2P
 Q6IDM6yAWZACPuvNRKATMlUXEX098RNVzGBJD56REJGVsY1E7bHLXAZe7HevmRk9Z6v+kX+7S5x
 7HgjXuvNP+rcB6SOgiMn5hHZURSJJqW/o8WgLsW3OO458tXwmsvIDQBe8bW/mwNg9sCn/W2XDB2
 1xCYyw+MHRSeSvVISjoWsaCVAlAmS4oSkso9G40nqGzfUeLtbcNoecce+4DRghShk4T1r6gATAN
 B1WqAGxQ+QWjCGjI274PFMskT312WPudlWEX4WESCpPE6z76IWlceRtbSMSw2UXunScQXsegd99
 99eGLIjCWEGoYQLwxlCq/QRK7JPb3Xu4FXg4fSNDkm6RQBIN4l1i8g9HYt1/0
X-Received: by 2002:a05:690e:190d:b0:67c:10f8:ae42 with SMTP id
 956f58d0204a3-681da908f41mr282922d50.157.1797674006271; Sat, 19 Dec 2026
 01:53:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
 <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
 <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
In-Reply-To: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 18:53:15 +0900
X-Gm-Features: Aa3M54q4qvSYeuMZOg6l2Ib-1txxaLSWxVpTqkqmNG3vtoQKxvqn-jEJQLMKoN4
Message-ID: <CAKbEznsXT7VbaWug5fnuESgOxZACFmNh6U3k9i+eFxPXwmFgiA@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 7:46=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> wr=
ote:
>
> On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com>=
 wrote:
> >
> > Sashiko's review raised two points.
> >
> > Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as=
 is.
> >
> > Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the=
 SW
> > cleanup drops the GEM reference while the PTEs are still live, so the p=
ages
> > could be freed under the GPU.
> >
> > A proper fix (an unmap that cannot fail) looks hard, and I don't know h=
ow
> > long it would take. Until then, I think we have to accept one of these =
two
> > on failure:
> >  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
> >  - free in SW as v2 does: less leak, but a possible UAF.
>
> Looking at it again, I think an unmap_all() that cannot fail is feasible.
> I'll send a new patch.

Hi all,

This bug is fixed at the root by patch 6/7 of [1].

The fix splits the bind paths into three stages (create, apply and release)=
,
so that the apply stage (the unmap) cannot fail.

I put it into the VM_BIND series instead of sending it separately.
Fixing it on the current upstream first would mean reworking the same
paths again in the VM_BIND series (immediate mode, bind path
consolidation, etc.), which would greatly increase the diff and the
review cost.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
