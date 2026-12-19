Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E91606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 08:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H7AOEH5E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A68AF10E180;
	Sat, 19 Dec 2026 08:28:28 +0000 (UTC)
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com
 [209.85.128.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB72310E086
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 08:28:22 +0000 (UTC)
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-8b4f4095a7aso26120827b3.0
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:28:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797668902; cv=none;
 d=google.com; s=arc-20260327;
 b=RHbFUqQTqA1xtHfRKF1mrFSpnciuIKRCBesm6PE0S+6KhvOocnumjeTyFLR926221M
 ZpWQ/E3BJ5eIf5TRnB4BBzXJoMu9D/C90MB1FKR6bC+VKG4ASDJlcgIlmKQYFHLinFnM
 rsIvpenJBBy5skCajTheobHpmPferzn3uz/VwmWlaFtG5f7245TW9DgHsyOvm5PE3DQm
 MyqOXhPkcOTC8HHHP3e+9h+VFYsReXKaSn5IuopCAxZq0QUaxOishfj6f0+5VE3fnzFu
 WC981liJKLvumbObRj16Z8GLsEm0rWOGakwsbSZUC8lbzW3/tfpcgLiwyPhfCjReMUg8
 Awrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
 fh=qN14cY/r+NcHukvCmLy0YiWmfUfSEL3IXxxnUmHrRMI=;
 b=KcigyMhvbWSAAnwe/d5pt1ENxEGw5/QA2G4mnY5qTgdd3tD5PFDOSAZmphuYTRg0ko
 VC44sr0XriRLyYjinvHdz3VKfL1tw5NBH1sOJsLSzyLl2jLbK5/46pNjo1BrcdPOjxF5
 L3ajnnZb4SanPdJNW9TQ1IFIqx7Q5rOg0bm+HFJnJi20nhaD7hpqLUd1+igjb1jdbhR0
 t4kvRVHMMI/Fu3c+Fmv1Z03+6iAi2l6P9eqHZqb/qq7AwNywxG9qNMLx7cPAHm1LSF9j
 QZ04SOYj5qxEbU72cJ17hqy1sKHBO9o/92wogSp07EGa7H4YyTz5q19x5nRDcQodgbQ7
 8d/Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797668902; x=1798273702; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
 b=H7AOEH5EHNKcOqKgcyyMtYdq2ba+JR8SEhjUjHcPBTzqVe9CBt3gIrVvTZnto7mIk6
 N3tjtTcdHG0CSPgBT/eDAvoIIopiRgbD7EMAwrzn9ZMEKWR+YD/biimWPUj1Eo5keZEo
 jSNeg2bvi1izeb5Xcrv/lKTnJiicYOYu349XribHltPzOruWTiUlFdgR6d2uhTXJ6H/+
 HJZa1LEGQbyS5CUySLAvHOOO4QvYEbBpvXr8vleNKjgm8CIRM7VWzRDSOdQQREQqS8tN
 fnPqsscIrr2eGM7fcatfJX50JYg0pRHObMpMdHLFR/gh/U1wagiPIT6Ymespvaujwygq
 MNtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797668902; x=1798273702;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ir502M1Lo9H0Eo2VqkY6VOHUIE4ej9UHRky0/hOU8HY=;
 b=eV7KatGP1POOcGuJW57E6XtHsibBMW8MZiyhH1WE5PAgkCcLFFx4i6QCD531DMXhNe
 0jPTK6EyZxNVzCK3XLL68O3D44wiKlyW787A89ywNz02CcOIH11q5iLL4R6Q7EYfYl0C
 woE42DWN4Xbkz1I7x6Fjm0Qs7Oa8/Dq5HvJqbge1NLzWE/G71OTYP7vnKE8n4/qvrYP3
 Jd9AZaSmgxCxuIsKEW3Rq0FPmIvtBEOOT9kBXhUFpliTJakNppRv2VdTv3u0pqObcaHk
 ZEgNhOGloSdpXfsYOOoo6ioHIQJ8i+FTb2bppx1vB45WbEMyHjz+czCwA8ajBrxDdwC5
 NJvA==
X-Forwarded-Encrypted: i=1;
 AL+hErGxeekbM6yruHogqAO3R4q8qYs7/1KKgiz5YWKpjL2I/cgJxj9F2ddkc49a17pdJGUI0jicIsIGY7U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKzNg/IlVfyyx8Y6tzmQ8gfPW8nAPqadKFV2onYE3iMNT9MZHm
 AV6xnGhrAB76Mb0TYvlpF+aXlB2BkZpy8wXbkP7+u/sdzjlDL4iwFyZzqVQ3TwQNUqvTEGmPJ8T
 xX5BILjeUXn9S5rPKzknEmYfDTVvWXfA=
X-Gm-Gg: AZFdTZcVHqLPoseMBJ+t5XUYQLvbbgxpOYPvPsXuokTW3QDM3Th3pUZIrXDiqLMGMZv
 we8I+8iJpxASc2qJWQlJcvT2v/U0T7QCkmLfP4DcNjPwsBS69vk6Rwyp+cvgtQ5nDDNnbhBC2Kb
 n7uNRXGTatpQi0Fkg1Rn2GYS+gRgLAweIBek8jjm6VxxirNbUVTjD0NSnaPD2ZTx3qETEG7U2fy
 o647YFMvPXyPkl7oD5xIf/aU1E40HtY9gdg4QsAsZQkc738zZronwQr8cB3G7w63ZhcW9w2d7/W
 9CtyJo0/DUrjU8zVntNJ1WvP+x892SxbCLeZnB34+SLW7bd2zAGhDCtzpsAvrqzHmA09EmQ8TMu
 z6eipTK0nPTCXPh1ZoDi4aaO1DtbZqNctBXMQeQlfWXfxljM7yahtG/R+Jzvsu1ESGLujWHS7JF
 RGDSwkbg==
X-Received: by 2002:a05:690e:47dd:20b0:67d:bd3b:3b63 with SMTP id
 956f58d0204a3-681d9e968bbmr229984d50.30.1797668901886; Sat, 19 Dec 2026
 00:28:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261114062448.1513-1-arpe1618@gmail.com>
In-Reply-To: <20261114062448.1513-1-arpe1618@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 17:28:11 +0900
X-Gm-Features: Aa3M54oiGD1mv8wRB3H_s-yb0aMN-lswpI7zqzYYraNyP18Xk_2pOlqttVM6GPg
Message-ID: <CAKbEznuogFvBj1zys3R-DkGP+D3O0N8mTWq_1=f0ptfkSpzzwA@mail.gmail.com>
Subject: Re: [PATCH] drm/imagination: Flush the MMU caches after unmaps done
 by a map
To: Jiwoo Kim <arpe1618@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>,
 Donald Robson <donald.robson@imgtec.com>, 
 Matt Coster <opensource@mtcoster.net>, Sarah Walker <sarah.walker@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jiwoo,

On Sat, Nov 14, 2026 at 3:24=E2=80=AFPM Jiwoo Kim <arpe1618@gmail.com> wrot=
e:
>
> pvr_mmu_op_context_destroy() flushes the MMU caches right away for
> unmap operations, but defers the flush for map operations, which it
> tells apart by op_ctx->map.sgt being set.
>
> A DRM_IOCTL_PVR_VM_MAP over a range that overlaps existing mappings
> unmaps those through the gpuva unmap and remap callbacks, with the op
> context of the map operation. The flush for these unmaps is then
> deferred like for a plain map, although the page tables that the
> unmaps emptied are freed in pvr_mmu_op_context_destroy(), and a mapping
> that is replaced entirely no longer holds a reference to its BO. Until
> the next call to pvr_mmu_flush_exec(), the MMU caches can still refer
> to the freed page tables and to the pages that were mapped there.
>
> Record in the op context that pvr_mmu_unmap() was called with it, and
> flush the caches right away in that case as well, before the emptied
> page tables are freed, as is already done for unmap operations and as
> the comment of pvr_mmu_flush_exec() requires for unmaps.
>
> This was found with an AI coding assistant, which also drafted this
> patch and its changelog. It has not been reproduced, and the change
> has only been compile-tested.

My understanding of the context is:

- Unlike a map, an unmap must be flushed right away. Otherwise, the GPU
  can reach the freed page tables and pages through stale translations
  in its MMU caches (UAF).
- A VM_MAP also unmaps the parts of existing mappings it overlaps.
  However, the flush condition only checks whether the op is a map
  (op_ctx->map.sgt), so the flush is deferred in that case.

So this makes sense to me.

Reviewed-by: Gyeyoung Baek <gye976@gmail.com>

FYI, patch 4 of my series [1] fixes the same issue while reworking the
bind paths. If this one lands first, I'll rebase on top of it.

[1] https://lore.kernel.org/r/20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e8=
3@gmail.com

--=20
Thanks,
Gyeyoung
