Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1E7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 07:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3drbFvu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8BAEC10E04B;
	Sat,  2 Jan 2027 07:02:08 +0000 (UTC)
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com
 [74.125.224.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CFA8A10E13F
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 07:02:02 +0000 (UTC)
Received: by mail-yx1-f52.google.com with SMTP id
 956f58d0204a3-68254272790so4721458d50.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 23:02:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798873321; cv=none;
 d=google.com; s=arc-20260327;
 b=a5pyLFdxRvCt0RRaOGKuFjW5XciLpPd/bunOM8qmm1+Salt1k5YAWZKa8OMeCknVNF
 j1Brb5W37Uh7VfN8YbzeB2QyWMxfpFLB9L9G9yn87B5a8vYItY/GMdiT+MnFtoHhVnoe
 LLF4vJ8FR2DFZJV+NnIjufoXFGDG7pfIsyuAbKg/KD0CZohnjQ7vYCicAoYEeWvloCS0
 QjQBpUsQcMEiOdXstE7exBtPGd2w0suXWTJOusAZ8ltUEEGPhH+DgxzfGAcdZLXKZtRU
 llygUFHYNq6MWZR2O7Jp4E32M2vBv/KX9SLVwK0ZVI0RdJBxBEvHeu2B0UIgS5OrlafV
 ZeZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 fh=S7li7k84gzidX3ifx9vGW1GZE/J+cSKjB1zVKr+s12M=;
 b=hhh3APGsGpEiPyFX0R/37qgfnstLcLfe35umZKEIX2DTbWezHGhHb5XICG/n+Rra1s
 QAUdYIVXJqRu997Qxkyy6Uqyoia1PdEwDWUZ4uAUP1UJg27ytUjp8teu+t9VjCNNi4tz
 0AU/hqQogpEGcLIUf6vQC9Iri7veCOfQrJIJsbu7QyPjOAYgDbN7edd25EYsUai2F2kg
 M5Jy+5V2zsrNKgsI39jjd0EbRqVOZS+zcb/YrSf+5m8NtwPpG8aUzyhy+dJ5+sPAOfXq
 WW6132V/AH6+pKdZZ/ukDNV07nsIWjvVKsRrdhk54XG773KSDno47SaqTdK2ZVy9LtAx
 ZuKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798873321; x=1799478121; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 b=P3drbFvucsbl/1I5C2SRNZYN9GbOXvtWOgVeLyGfN+eJbfJm2Vb33PRVFNft9xlgoy
 LbAHZU8KVYB9rm+pWdYKkH52oogtRDKYtLHTuzhuqfmLxmwdShJUzK95WL977vRANRlP
 nbOqMpMXzEmBAH1j2t4xuMuxB0eO5mwZjm8CbOBhmJtEjUh9EeCNOXg2o/gpMF+nt3df
 YqAis1W5h/AbbZGmbcfj9CXVgYNspamT8/Np3ATETMpcHyHAfk89vW55I3QN5IA3YXQz
 +HsaOLi8m60+u/Ts49WN/0eJyynczu01YJQCJnKe/C6CsglOOzP5HGc6/cxTYnTrjaPY
 RwPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798873321; x=1799478121;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LmFYTSh3zTjScZ+PxchUptzFDww9YURbG3vn9ggihOc=;
 b=tOgiCZtzigCOZ9ws5dA8YRYVWS1QIzvQJPIPguJb6Qb38GXgEwColtJaREOnfysH7z
 eYN0EPIzVNA9M23W7FT4DB9UOftiJvLZ8LhmGL83awk8sQsuzoPJF6o2gMcW6L/D1tN+
 U65yyqXogaQj73gjVdFReECqqWPYdV04QoWm8WwDqJeYK0dkfqAM58tI3h6rjG0DyvwU
 N4BtVjpQRAzx4u4oNQg+fCzIV91jLjHFqatcOEVFt5kSZrL9SclcinN10Kf8DBLKoy7v
 qWWyMAHkkHWl3OrWVjUD8bi2VPRoD/cxze104eOPRRI1bac8XBYw0PAXa+3szQstAN/Q
 lM8w==
X-Forwarded-Encrypted: i=1;
 AL+hErFqKu8S2UJMFIF0j7NdZ7FY6qCj/QpHMxzYyPRyAa7jkP/hSp/OBoc/yJWaB5VEeIC0n9A8vMCIa5g=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE1vDMK9cVvdMXsiUbc/0aZ5kegbXMIWYE1AsOrCvzI61z1q2/J
 GCeBcue0sTg7eT6HmwPSbPvK6oAilq2ZuI3QoKqthXBRbeZRKNoSz8JsXyJLr+RuWNhmPBZEM2t
 bn4JKsZX+a6/hDv1H27kWyDmckMuxPU8=
X-Gm-Gg: AZFdTZc6XKgq42iz9/znglxGARlEAIDZck1BbI2k33Ig7zSPir1rBIZMufLV5dIubfR
 /KSqgUsCAzYUlLKWLdlRuhoeNArNejXJJjEglgX8oISuWYtjAIQ2PNjTPtsX2+H2y8gj0ZQvC97
 y1nzU/2FoYVA1XqcyUOCsADvcFz6Aho9pcT1GZctqzziD6qd1jviflHLdNun0wXu7SSWbsba3vh
 LU8ENgrOFYrQY/CkRsTs59NZ3Gf6Ot+B8dv0nDwpijUNHOgPlctwq3A2M4TV6kqiCOv05g7NLuM
 bCx+woIf3hjT8xqcISD0C9yH/UG8B+DeTmraFWuAm6jzxRcP7ElT3DkHAgZHrK1z+cKSI8KIad2
 2T2CDIvdB/lX9lJmssPYf5avrKEnQLwCu6IT2byBbzhb59THJW6OrnQUkOnM9
X-Received: by 2002:a05:690e:1202:b0:67c:1557:7b4f with SMTP id
 956f58d0204a3-6820ebf2ef2mr8001802d50.141.1798873321448; Fri, 01 Jan 2027
 23:02:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
 <20261228174233.90250-3-tvrtko.ursulin@igalia.com>
In-Reply-To: <20261228174233.90250-3-tvrtko.ursulin@igalia.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 2 Jan 2027 16:01:49 +0900
X-Gm-Features: Aa3M54oS64VCN62Bggny34K_2x9Nqx937bZcIx5T_9GjHNAKTc1kKx8KdVpMdJU
Message-ID: <CAKbEznukdF9M7+PcyL+AT5kLC2V+b9Y8HSn2A0VeGvETXv+K=g@mail.gmail.com>
Subject: Re: [PATCH v2 02/10] drm/sched: Mark drm_sched_entity_init() as
 __must_check
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 kernel-dev@igalia.com,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>, 
 Philipp Stanner <phasta@kernel.org>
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tvrtko,

> -int drm_sched_entity_init(struct drm_sched_entity *entity,
> -                         enum drm_sched_priority priority,
> -                         struct drm_gpu_scheduler **sched_list,
> -                         unsigned int num_sched_list,
> -                         atomic_t *guilty);
> +int __must_check drm_sched_entity_init(struct drm_sched_entity *entity,
> +                                      enum drm_sched_priority priority,
> +                                      struct drm_gpu_scheduler **sched_l=
ist,
> +                                      unsigned int num_sched_list,
> +                                      atomic_t *guilty);

This adds two new build warnings when msm and etnaviv are enabled:

drivers/gpu/drm/etnaviv/etnaviv_drv.c: In function =E2=80=98etnaviv_open=E2=
=80=99:
drivers/gpu/drm/etnaviv/etnaviv_drv.c:91:25: warning: ignoring return
value of =E2=80=98drm_sched_entity_init=E2=80=99 declared with attribute
=E2=80=98warn_unused_result=E2=80=99 [-Wunused-result]

gpu/drm/msm/msm_submitqueue.c: In function =E2=80=98msm_submitqueue_create=
=E2=80=99
pu/drm/msm/msm_submitqueue.c:230:17: warning: ignoring return value of
=E2=80=98drm_sched_entity_init=E2=80=99 declared with attribute =E2=80=98wa=
rn_unused_result=E2=80=99
[-Wunused-result]

Maybe we need to check the return value in these two drivers first?

--=20
Thanks,
Gyeyoung
