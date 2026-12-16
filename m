Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30CC56077CB3
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W0XOx/3o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21F48112C58;
	Wed, 16 Dec 2026 21:04:12 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9840D112C58
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:04:05 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3aff86b9d91so870101fa.2
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 13:04:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455044; cv=none;
 d=google.com; s=arc-20260327;
 b=V309LTn7RbO8DT93TdqjRFvnZ2Qu8gKuSh7DYVSBl5UhsNZ1JaW70kwMI7YKA9THC1
 ROYhnvCUE3XlMqvwO7BDcFAzaONwM6ewj1j1ZatLVrHxbnmT3p/gey61R4O2JsqVZwvE
 4WmE36pxA4G84+t50o7K20h1yHu9hFhqs5gHXOzLYvBJ8OwV98qmi/IyyI2BS/BBouyG
 h2o9IOHLZhZ72wmBkcJgHV6ETWx8/piXbRVnpqRVSvaSgbsI30vzSIYUPVzseTnWWQ5R
 G105OrtpYbgADxAo/n4YxeTkh/QtH8u8U5rgkgtvNRak8bpnBoHB7SDIQs1F8I9AAya6
 2d/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 fh=iU3u38oneLih/HNe1gKcT690lw64t0EdQSAmMs8l6o8=;
 b=iz0mPBX5xehF5OehHaEMQi/EHNTZynaLLnpX5kDOUTzwFQ+rp7/SjfnmQgFVyoWWN8
 0hkhzR6C8HMGszM7N9meRWv/gfaq6aiSkx1Yfj7g0uBYptRADzUgP68vsEy6j3KD4beM
 Ul6kQrNrSShTxqjBqB3jpTod+GzcONBoEJ98aHblKZkXOIlo2/rlhrKW+aEGSVJr4A6b
 DdbA3Bmh72GLvKfNkpeG90V+uoNoOsqF0/LjxcmBsXZayuGtvZO3SOvjho8SPc2odvQt
 yW3cd8edJiJwDRGjMyTAWp2tKQZVg9GxnsFUPjN7z0eB8C62GH3i92RagDoPT/71QCSB
 ubnA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797455044; x=1798059844; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 b=W0XOx/3o0zf756y58aXj+HplG3uIPGINx3r0i7n8XIrixGTupYC7oI+QF81Kg/Ucpj
 Q2FAXoOZ/XOVG/8nSzqwuzd3wRsSo0+NiMCpD7F0eoFe+lLj7Pg+hQPmc8H81KEYT+EL
 rXGNz6RxvmTft+/Djls4MnVa/fWJYma+k/8DOt4JHLZ/UW0y/e9nnxKRSygBIMluU0dg
 Zrf4ORGOkme0dp8Jqppd7lhLz1Nb6hwKdGe0X+EkvlOW4H2ECfJe5oSiJHoMY0Ye34X5
 TE4Cdcc8DX7IpbQ3xZ7y+9/AaWvzx6QUS3094ahm0hRG+IGzRIyK48ExNeEL6vWsPbc1
 QQ2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797455044; x=1798059844;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ywsM4fN/tvGGcEh0VbtBJ5ygDzjniDeIirWhan2+nb8=;
 b=MpmFpanEw+B7bbdq6QlMjNwPle3eyoP5/PyA573h0fQ+iHQWGfB+rxrNntQ9xaCUly
 ZXizVJ2P1l9/vKViyvrAEW3Q63ET7eENXgeuXSVcvJbmYlpnRx8wAlbQpuMFDSgMUsV8
 /WXsp77/RmFbVahUo+vhiRK0a++TjlkDNgmbXZkTRJ+hJRD3JAKy08CBrxtKra/Kpkf1
 T3NApiWlD5IBJAaVvgl89rEcRVS42zqpY9K80VGbUg9IE7iKA6bxyZ2QIQLO9PVBmSfm
 xwerBYhMsFmXtKj5V9k5d9EHCeARwtMabW5+gRI6cc3WWNBB7p3q2ZrSdtsAlZU8Gp80
 dd2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE6CO8AjknwYXCNs3ac4fnHiFjpkkiCbCS7p9FZRn4vc7gU9500+ij+hdm6AECvuN+hgQjTpI3ncq4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFYb4kslRhi6axk2uEZ80YHPAJGZ7b1/gsZE42tXzJrTaoqDwmD
 RmiVrpQZA3RMOijSJUojc1v8ZUXoQlY653CJgyystEBQIqV3jPc+dj2tFXjZ9XX/k4GEulJMAq4
 0GxqQ/xeMGhAapAWJeC/7khr6B+Pxxck=
X-Gm-Gg: AZFdTZe9TGEh7ryibndNXJe6R4yYuEd8/nj9TAkwUJLO0haiXNeRJAVt/jnWMYOtou5
 ZyIJE2SiXIDtTeELKCVqbY/IiYPobMeYqMA8nDbFA3Y5LEj60ASzm8TJfEGplFxOj50EVsPnWY7
 pcO3hGm8f6n7AWxF2WqHgz+uXB9ePeU6/zJwYDOBe+eMVvPvgMmrS96AHjaVIsMTWas+x+M8vRX
 sRdJx5qutaYhQg0pLBplrSXLjt2LQ0Rl+9gHQx3a3TjLbi91ZXOHNK8I/zu+idRtME2yjrt1oIl
 Ygvjs4OTdBPTA5KoC9/cOkk0VO4CE65iIZ3TteoFqw/elP6w8KS5KFtfHFseJAbtpfkTku5crkB
 9EQSG5bVgq8MjLxFEATN4uOS0SddUaIZvaf1l2BjNLVJf6+v8v8IPWXJHrqZUdvrLOPR+QvhiRH
 EbL+HJ/jASPYvIwDagauFNPk4U5XGKxAKEvV9tUwtifwraj/tFftKfnl2uXL07TZKKF9VKI0QCy
 DNup5TnjVS3FGa4iKuqaBP0zn8s/6foFQ==
X-Received: by 2002:a05:6512:3087:b0:5c3:a142:baa2 with SMTP id
 2adb3069b0e04-5c54dd2262fmr995813e87.14.1797455043453; Wed, 16 Dec 2026
 13:04:03 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
 <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
 <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
In-Reply-To: <8033f8d5-6c97-46c8-8a58-e831ffb2b5a1@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 16:03:41 -0500
X-Gm-Features: Aa3M54qhxHwYdbopSp9zdaeSCEegbuU_a79KKKncnvSNpiiwz4_KraZ81tO9aiI
Message-ID: <CAEdQ38GjvX0wK4nMRyG6Lz6N2smYZAvoAqzDghJu9kSaXiAW2g@mail.gmail.com>
Subject: Re: [PATCH v4 2/3] drm/amdgpu: don't read VRAM for the devcoredump
 during a reset
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Le Ma <le.ma@amd.com>, 
 Lijo Lazar <lijo.lazar@amd.com>, Hawking Zhang <Hawking.Zhang@amd.com>, 
 Jack Xiao <Jack.Xiao@amd.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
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

On Wed, Dec 16, 2026 at 4:13=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> Instead I think we need to stop waiting for the devcoredump in
> amdgpu_pci_remove() and make sure that the core dump is wrapped in
> drm_dev_enter() and drm_dev_exit() so that the underlying device
> structure can't be freed up before it is finished.

Thanks, v7 does this:
https://lore.kernel.org/r/20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769=
ce@gmail.com

amdgpu_coredump_fini() no longer flushes the worker, and the worker
takes the reservations with drm_exec again.

drm_dev_enter() doesn't keep the drm_device from being freed, and
holding it across the whole worker would make drm_dev_unplug() wait
for the worker in synchronize_srcu(), the same wait as the flush. So
amdgpu_coredump_queue() takes a drm_dev_get() reference that the
worker drops when it's done, and the worker only uses drm_dev_enter()
around the VRAM reads. Since nothing waits for the worker anymore, it
runs on its own workqueue, which is destroyed at module unload.

Patch 6 has the details.

Now if Sashiko will just stop finding new issues :)

Matt
