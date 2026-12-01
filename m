Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511F3606A332
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCHCCHhR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D18D10E9AE;
	Tue,  1 Dec 2026 14:56:22 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CF0110E9AE
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:56:16 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so19391217c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 06:56:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136975; cv=none;
 d=google.com; s=arc-20260327;
 b=Ai4t/rrk8e6QZQPGJbOL+3dCxJOUsAxKeZyrz2RtEzitho84JDUGwQjcpCZTPtDQqB
 ewyOFvEPVQ6g7VRVAwlAXlTwMy5vsGEE8WmAxqfMZFQRwj6+zxPZcu4fN6jzuB+GhAx+
 nyEDFlNXsWuUD36uV9vdUU1aWQg5nDdhH8V91pmsSjbV0+IHN+J/7TdVlHuCAovjqQF+
 8cFTN5XiRSzRs/58gkP+YE43mXUKutxwtf8NVV/PVwN/q/FWy1j4ZZ1grH8cmMd9WDEo
 2ndCBgrEHZFzVktk1H+6LXKLKXoF9Hbf6Zhg3EO9k2UwKXIBwwcYg8cb3tYVpoxv4WsJ
 6I9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=TLlP1asH6MOkZKzMLYCeekDnSy3eWwF5bduN5vBcx2E=;
 fh=PXY9s2Ec18rYV1oUEB77c+3u0Zavnh0P/gnUc+HrZxs=;
 b=LzAUvoDDqn1p65yhM91CR5QKJMCFlEQshsJhH5ZdewJSxtLuwXdtAf9vIgoVv0tjnf
 4RX2RHKWF/dXC4KkBJr9HtDs0D4alYQWomrqcIOB7jSNz+X98WwAzPyI1xXtzpOlKT8y
 Ovk/c1F5DgwrTLRbejH3RS7rQvGgjdk/MCW+Loph7QK7zY7uEJnOiaGB7AwHp5SPNUww
 dIhuHSNhkeRGNhTraSy6wvPOVswa/Qwdvx7brlQRBnDGEPjwTz9VXPhSEFMWsFRIIBoc
 ZoeEr7xyBS4m8gFGOTC9M7r9BCm0UaxF4wO1duxzlmyQSD0RtXK23XVM/K4N/cZF33Tw
 BuJg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136975; x=1796741775; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TLlP1asH6MOkZKzMLYCeekDnSy3eWwF5bduN5vBcx2E=;
 b=hCHCCHhRErYQ9PWvIiYL4JFcV5j8wOWJ3AEo64xP77N2Zn3qmUQOHrmYC7jkwtYWo6
 JjTNzA2aSdCn72kTnv3CI+w1Qfkfrsi737ZovrSRXmacap0En4S142GXlKQu4mUlyTfF
 2+YzuBweZNGrBFS5Sjf7n/+myaEJOTaYabrZhRwnb4sYNPynNsxaO36Yxjq4ANJZN94n
 jMxwIti3rx7K+5jjWMb2or3IkRmCRX7GB9Zoi5b57ycVYHVgiuViXcrdMmJzXFtgJQcI
 L4y6m2RhJ+OQBvYPezTwnotKSc/I0DULjQ15a0y+EB3G/l6Tn4Mbs2hef1GI+Q/sHINy
 DouQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136975; x=1796741775;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TLlP1asH6MOkZKzMLYCeekDnSy3eWwF5bduN5vBcx2E=;
 b=aVDYvalCS4YD2d4TFtcN3naJJ8p7rVRoPZmdiKp+eKubYccCX/LSl7zOTj6AIwRGkR
 JqNRf8tny4HWtQo1RlxfIPC/1PaygnZM7D/FOE6i4ow8AU/jR21PM4+5TDsuGW7NPeJC
 bx0QSOCt1Pmj5Bi5rD6GaQ1oogfm2csv9P109oQsK3xVj6xzLwkqDfm0mCFgFsSMsV7G
 nh9yT3YfEw71rW+x+KsCig1QPnr/kVJZABrgt7VXrgYA1W5uqB7PbIDkBil8Ppky8niw
 5xOZAQvqWENGGI/eEcZ9EVxnWar2779y9Xp5uK1oKnQS1CvEwWLWN7PT6MGv0x/hzCD0
 mXbg==
X-Forwarded-Encrypted: i=1;
 AL+hErF3YzrcmXCtMCZ5TuHc4heoIW0LnvFtVhSm4gnUK9MMbU/JsOrNM9EPTJ+33+Ppq01PikPon2Ya69k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/+qQA0gum6OlQJjaPzhlu/hFAqIHLSTR3woNREv0w0Sv+1N+jQ
 B4+buRnudB74RHLQvt0ajvyrpF5mktWhw3KEZUEe+ois0sooDBlP3VbydU2SHyO4SWT1NT+q8L1
 ap/e1aZTGUsX+Odb7N9KBVvMqWc1gt9U=
X-Gm-Gg: AZFdTZeMCqbE+kwzOCghqiNEeoBDvINhnaLDdzu2k8Gh8oCbTmQsviN3XIheUfAXRtv
 NHuyuTRNpVYKQUtSAtWm+SI84dSH+pFtUXkLBOKqznyHc+cZ9f3TGyAswWtaB0FgouQSVQYSfrO
 Fde6AmiMyDBR0eWjDI4/Gs3l9aM5JFp34lrER8bE/9D6AJq+EWVyGP50LS9P1gJbA3roIme3DId
 0R/GaO9UO0KQK6YMCZpTe9dL3N0VG7m402BpJ4ZPEsT2fRVCOkgQ18UQcvzSPq+2ilQaR7oTMqh
 R7h6JKwIuw+fpruqY+vhcBoNhG5LLQbrExiUC3f4QxCbVuQkURlpGZRlRECnXgnYdyPQ+cQBajH
 HWAidGOK8UANVciBxMO3Bj5LlnFHTf9jFA3oGDnTw8qmvl8UZ3pSa1HOAPe5GKIfnTsv1+ZqtD3
 JrNow6AiffxfiU8nk=
X-Received: by 2002:a05:7300:430a:b0:382:7375:1306 with SMTP id
 5a478bee46e88-3856fc603eemr48845926eec.14.1796136975060; Tue, 01 Dec 2026
 06:56:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-etnaviv-stall-prefetch-v1-1-1e384b2325a8@baylibre.com>
In-Reply-To: <20261201-etnaviv-stall-prefetch-v1-1-1e384b2325a8@baylibre.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Tue, 1 Dec 2026 15:56:02 +0100
X-Gm-Features: Aa3M54rGqQhdXlCV6GMzecQcdSEaWs4RymEM1AhWUzLY6OGVUXG4XFW0-9FIQN0
Message-ID: <CAH9NwWd6mvhDcc4_0GDbUJsLEoTq1rUaLYYRm5VbYZGLtbzp4g@mail.gmail.com>
Subject: Re: [PATCH] drm/etnaviv: set FE stall prefetch bits
To: Daniel Drake <ddrake@baylibre.com>
Cc: Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Philipp Zabel <p.zabel@pengutronix.de>,
 =?UTF-8?Q?Guido_G=C3=BCnther?= <agx@sigxcpu.org>, 
 etnaviv@lists.freedesktop.org, dri-devel@lists.freedesktop.org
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

Thanks for the patch.

>
> Stress-testing Allwinner T527 VIP9000 NPU with jobs from multiple
> processes, I observed occasional failures where a "MMU fault (slave not
> present)" error would occur and cause a GPU hang and cancelled job.
>
> This happens when pending jobs from multiple processes have been written
> into the hardware command ring, and the hardware is able to iterate
> through them at speed, switching into different MMU contexts.
>
> I observed that the vendor kernel driver (galcore) sets some Stall FE
> Prefetch bits on the semaphore and stall tokens on some devices, and
> setting those bits completely eliminates the failure observed. My theory
> is that the NPU concurrently prefetches some data ready for execution of
> the next job, but in this case it was prefetching them from the MMU
> context currently being executed, rather than from the context of the
> next job. Setting these bits delays that prefetch accordingly.
>

I have seen that too on 3D cores, but have not found time to send out my version
of the fix: -ENOTIME.

> Set the appropriate bits in CMD_SEM() and CMD_STALL() when the hardware
> flags suggest. This matches the vendor behaviour and completely
> eliminates the failures observed in the original test.
>

This does NOT match the vendor behaviour. galcore sets it only in
functions related to MMU.
 - gckHARDWARE_SwitchSecurityMode(..)
 - gckHARDWARE_FlushMMU(..)
 - gckHARDWARE_FlushAsyncMMU(..).

I will rebase my version of the fix and send it out to the ml. Feel
free to test it out.

> Fixes: 17e4660ae3d7 ("drm/etnaviv: implement per-process address spaces on MMUv2")
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>  drivers/gpu/drm/etnaviv/etnaviv_buffer.c     | 53 +++++++++++++++++-----------
>  drivers/gpu/drm/etnaviv/etnaviv_buffer.h     | 12 ++++---
>  drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c |  4 +--
>  3 files changed, 43 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
> index 99c91a9eecf1..87946dbe62ef 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.c
> @@ -21,10 +21,20 @@
>
>  #include "etnaviv_flop_reset.h"
>
> +static u32 etnaviv_stall_prefetch(struct etnaviv_gpu *gpu)
> +{
> +       if (gpu->identity.minor_features5 &
> +           chipMinorFeatures5_FE_ALLOW_STALL_PREFETCH_ENG)
> +               return 0x3;
> +
> +       return 0;
> +}
> +
>  static void etnaviv_cmd_select_pipe(struct etnaviv_gpu *gpu,
>         struct etnaviv_cmdbuf *buffer, u8 pipe)
>  {
>         u32 flush = 0;
> +       u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
>
>         lockdep_assert_held(&gpu->lock);
>
> @@ -40,8 +50,8 @@ static void etnaviv_cmd_select_pipe(struct etnaviv_gpu *gpu,
>                 flush = VIVS_GL_FLUSH_CACHE_DEPTH | VIVS_GL_FLUSH_CACHE_COLOR;
>
>         CMD_LOAD_STATE(buffer, VIVS_GL_FLUSH_CACHE, flush);
> -       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>
>         CMD_LOAD_STATE(buffer, VIVS_GL_PIPE_SELECT,
>                        VIVS_GL_PIPE_SELECT_PIPE(pipe));
> @@ -118,6 +128,7 @@ u16 etnaviv_buffer_init(struct etnaviv_gpu *gpu)
>  u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe_addr)
>  {
>         struct etnaviv_cmdbuf *buffer = &gpu->buffer;
> +       u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
>
>         lockdep_assert_held(&gpu->lock);
>
> @@ -129,8 +140,8 @@ u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe
>                 CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
>                         mtlb_addr | VIVS_MMUv2_CONFIGURATION_MODE_MODE4_K);
>                 CMD_LOAD_STATE(buffer, VIVS_MMUv2_SAFE_ADDRESS, safe_addr);
> -               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>         }
>
>         if (gpu->identity.features & chipFeatures_PIPE_2D) {
> @@ -139,8 +150,8 @@ u16 etnaviv_buffer_config_mmuv2(struct etnaviv_gpu *gpu, u32 mtlb_addr, u32 safe
>                 CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
>                         mtlb_addr | VIVS_MMUv2_CONFIGURATION_MODE_MODE4_K);
>                 CMD_LOAD_STATE(buffer, VIVS_MMUv2_SAFE_ADDRESS, safe_addr);
> -               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>         }
>
>         CMD_END(buffer);
> @@ -186,6 +197,7 @@ void etnaviv_buffer_end(struct etnaviv_gpu *gpu)
>         u32 link_target, flush = 0;
>         bool has_blt = !!(gpu->identity.minor_features5 &
>                           chipMinorFeatures5_BLT_ENGINE);
> +       u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
>
>         lockdep_assert_held(&gpu->lock);
>
> @@ -206,23 +218,23 @@ void etnaviv_buffer_end(struct etnaviv_gpu *gpu)
>
>                 link_target = etnaviv_buffer_reserve(gpu, buffer, dwords);
>
> -               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>                 if (has_blt) {
>                         CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
> -                       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> -                       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> +                       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
> +                       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
>                         CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
>                 }
>                 CMD_LOAD_STATE(buffer, VIVS_GL_FLUSH_CACHE, flush);
>                 if (gpu->exec_state == ETNA_PIPE_3D)
>                         etnaviv_cmd_flush_ts(buffer, has_blt);
> -               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>                 if (has_blt) {
>                         CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
> -                       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> -                       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> +                       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
> +                       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
>                         CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
>                 }
>                 CMD_END(buffer);
> @@ -292,6 +304,7 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
>         bool need_flush = switch_mmu_context || gpu->flush_seq != new_flush_seq;
>         bool has_blt = !!(gpu->identity.minor_features5 &
>                           chipMinorFeatures5_BLT_ENGINE);
> +       u32 stall_prefetch = etnaviv_stall_prefetch(gpu);
>
>         lockdep_assert_held(&gpu->lock);
>
> @@ -371,9 +384,9 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
>                                 CMD_LOAD_STATE(buffer, VIVS_MMUv2_CONFIGURATION,
>                                                flush);
>                                 CMD_SEM(buffer, SYNC_RECIPIENT_FE,
> -                                       SYNC_RECIPIENT_PE);
> +                                       SYNC_RECIPIENT_PE, stall_prefetch);
>                                 CMD_STALL(buffer, SYNC_RECIPIENT_FE,
> -                                       SYNC_RECIPIENT_PE);
> +                                       SYNC_RECIPIENT_PE, stall_prefetch);
>                         }
>
>                         gpu->flush_seq = new_flush_seq;
> @@ -427,13 +440,13 @@ void etnaviv_buffer_queue(struct etnaviv_gpu *gpu, u32 exec_state,
>                                        VIVS_GL_FLUSH_CACHE_SHADER_L1);
>                 etnaviv_cmd_flush_ts(buffer, has_blt);
>         }
> -       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +       CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
> +       CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, stall_prefetch);
>
>         if (has_blt) {
>                 CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x1);
> -               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> -               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT);
> +               CMD_SEM(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
> +               CMD_STALL(buffer, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_BLT, stall_prefetch);
>                 CMD_LOAD_STATE(buffer, VIVS_BLT_ENABLE, 0x0);
>         }
>
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
> index 4331ca8aac47..48039805f4c5 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_buffer.h
> @@ -81,19 +81,23 @@ static inline void CMD_LINK(struct etnaviv_cmdbuf *buffer, u16 prefetch,
>         OUT(buffer, address);
>  }
>
> -static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
> +static inline void CMD_STALL(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
> +                            u32 stall_prefetch)
>  {
>         buffer->user_size = ALIGN(buffer->user_size, 8);
>
>         OUT(buffer, VIV_FE_STALL_HEADER_OP_STALL);
> -       OUT(buffer, VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to));
> +       OUT(buffer, VIV_FE_STALL_TOKEN_FROM(from) | VIV_FE_STALL_TOKEN_TO(to) |
> +                   VIV_FE_STALL_TOKEN_UNK28(stall_prefetch));
>  }
>
> -static inline void CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to)
> +static inline void CMD_SEM(struct etnaviv_cmdbuf *buffer, u32 from, u32 to,
> +                          u32 stall_prefetch)
>  {
>         CMD_LOAD_STATE(buffer, VIVS_GL_SEMAPHORE_TOKEN,
>                        VIVS_GL_SEMAPHORE_TOKEN_FROM(from) |
> -                              VIVS_GL_SEMAPHORE_TOKEN_TO(to));
> +                              VIVS_GL_SEMAPHORE_TOKEN_TO(to) |
> +                              VIVS_GL_SEMAPHORE_TOKEN_UNK28(stall_prefetch));
>  }
>
>  #endif /* __ETNAVIV_BUFFER_H__ */
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
> index eb4b253ff835..ab9ee66efad2 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_flop_reset.c
> @@ -32,8 +32,8 @@ static void etnaviv_emit_flop_reset_state_ppu(struct etnaviv_cmdbuf *cmdbuf,
>                                               u32 shader_register_count)
>  {
>         CMD_LOAD_STATE(cmdbuf, VIVS_GL_API_MODE, VIVS_GL_API_MODE_OPENCL);
> -       CMD_SEM(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> -       CMD_STALL(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE);
> +       CMD_SEM(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, 0);
> +       CMD_STALL(cmdbuf, SYNC_RECIPIENT_FE, SYNC_RECIPIENT_PE, 0);
>
>         CMD_LOAD_STATES_START(cmdbuf, VIVS_SH_HALTI5_UNIFORMS(0), 4);
>
>
> ---
> base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
> change-id: 20261201-etnaviv-stall-prefetch-7f5cf1f68ec1
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>


-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
