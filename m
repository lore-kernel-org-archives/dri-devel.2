Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C41606A690
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 21:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pL0Es8ni
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA04D10E708;
	Mon, 14 Dec 2026 21:09:48 +0000 (UTC)
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com
 [209.85.208.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA03B10E0FB
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 21:09:42 +0000 (UTC)
Received: by mail-lj1-f181.google.com with SMTP id
 38308e7fff4ca-3b532103594so580781fa.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:09:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797282580; cv=none;
 d=google.com; s=arc-20260327;
 b=RYZQ7b3XmUa+F+DrbHcIkseT5XxBMgWTBAepMwO0mwXSnMnpktAfYauQnudVT6fXt4
 +i7eGebsUqXXuLoxZuGDrdAydubLzQ+a+2RAOd0Sf5NOFcDl6lCaqBrKSnenAxKgAfmV
 obkDvYfOysRx97mJrLIIWLq9svmhQW6xBe9Z4HRKN/oLQJEbGQxoizYAtNOljpDBQf7t
 ZxvqvyOyEh6edFaRMVosFxKn58fP3Zg8BFMtGQOpWFfp8QPynC15BOQjkWBTwSN/Iqfv
 eb6hDUplL9paxDRn16fP143Qz1s79qchN6UKu6RcOGgm2woX3vJ+jb95HaRxaoe8+xTL
 VZXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 fh=PQA2SrA+MMTw8+4+qxehi6pa/ssrf3yeOLyl7rS9RZk=;
 b=rPTeelFRepotxP0qAXGmcMPJU1D/ITRSpfQDtvn5265tXNar2p7sgevXMjM+g/vPMV
 heG29zsqtVA4BlgJzwVVjmxTotnp8ecpSZSFfNYOMHUU2e2GlHUO7fn7bXxuft1gPGHO
 4Nzx5wAhA/6gJUVziiBgrWLyDlJH1UH9vFSIM9a+651eK6M8xHayF3K2sYjt31HIBdr8
 o9imPKAhs8z+HBFCHNfTq3F2u+eV+29uU7x9QYMV3Mx182K8SK/ZnYBk0klkBDzF7NUT
 V143dqffjcLE+Tglu85M7ONWRRqgm+3LkHNcYcYlzv9XDfs6bAFmN6iAk8ItW6P2Wvst
 O/zA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797282580; x=1797887380; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 b=pL0Es8niHtpu8VFCZEY0k9rXbeiUgDebV/E8id9SKCVC84LDqeqoUX5BaYAOfcr3yd
 3yfXXsPmu6bUL1gQLwq7tti38KdYcbfQWa9XAaUDPQC8F4G31mO9mv9NElBOs4+mXZlT
 YSoYUzWpQc6Bk+z/5Brpul3fbpYtnCKIwKJT+apSjo9c6UP9vOnfEi8irCINuKgnjCeV
 yaN2Xp4LL0rfxU6v96zCBlIti0VC+6rTiWBZ2vrc/Ng15uUtAmhO7tg0lW9nrN5Q7ul6
 Ilfruid+eWvIBXUuJZYf0TTRN03UosTo65cjuGx0HDXG41VcESjInqfhhIiTaLjjZIAI
 rLVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797282580; x=1797887380;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jjByXjq0YKRl5Unsx7dyu6vhasHZxxtVOqg9+QzAx50=;
 b=JKSoEAPsiteOvFh6wwSAjQelXh2BCo2z4bM3fcBrTHeMTrX7YKl/c81dOhlmuurFzj
 kHpTIZgjNCqT/CzkIWTXLjYeHgWQfKMKN10+KpL9KfGLHznU9rU06l4lF4X9Zi786Zkj
 isgwzQT/+oSJAfLV1uQ0l+FDRC3/4DzGHB4uC/S2GFYmXDogdTadW6NEEhd0UFDrN2Ku
 pU8ByfNDX6l48N7KM08Cu7gGxSboioGwWPRgpDXZOO4OWkcMmPRYXDMOi64uKqovDvpi
 JP6+ATc7jt76dhuM8A2xvcAL5ZhiZyH7LdZ+gOoVA6m5xBpG5KYFPbVRS/s1RnmoQ89Q
 +BeA==
X-Forwarded-Encrypted: i=1;
 AL+hErE72597oBRXpiPA4arpiB+3m5IGvNv932guwcDKVgATpWAYSy/Q0t96B52sLkHQwMBPBw2xTJqOGto=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGd2f3kZW1Cm5bo3aQlyoUf/HysnKGPyve+BW0Qv1HlaqG6wqwQ
 yn9MHpDrP8UBRT2q0AtEQqk8WH2f+ePGmelAychcdKB9zEcETwv3apHCkZlTHW1JYH6ood+/l0Q
 kE8ZXb0kflLrOx5umwZIDIUSutev/B6M=
X-Gm-Gg: AZFdTZchEbbHx6donMQzfx6S57jUW7Q2FVjpcQMQY07QArceDuXT3ce01Z1hwjDa+k8
 +cSUT6Mpsi0pSkn+yFNxmDsit9cRjYWCV0DqSm48fjN+pJFxo6VEXFtefmuSK8qZzUVhmy+h5gg
 lkaLPdqRrWZbUoJVHfdQynGykvlK8tr7wcnLjUz0+LUruLi3s4KPGIYYssQMXEl9SXdd76CXqXX
 1QpyyPNWp8wNNoBVu4gRHI03SKOR+FJundP6rln3D3aw9iRmZzQ3fodnej17PMtP2izx+mR4gjK
 TcWiq3SulMI2YZ7Dg5mG6/mMcB6+WLLp7uTWeaBNJ26PpnKnXFczqJ+76sZs00qEMtuPsjRl3gz
 nGY3wPzMJVhC2EQCtPPzjS9/NGv+LrA01YGQUz1QcBRwfdeEd4+3n/lRo5DJhYU7JxWPWPDgemp
 5HSTfdOWCIczh9OjejFh1eP0kZyl/hucIJLGB/qOmhg3LkMn3x0GUHZVBaCnrWK/MhIwKqB3qBs
 S+leJwoqVnRbTAQhWpDG+LC3MnkjzaH4g==
X-Received: by 2002:a05:651c:3127:b0:3ab:2d74:720 with SMTP id
 38308e7fff4ca-3b4c294ded5mr18149251fa.19.1797282580236; Mon, 14 Dec 2026
 13:09:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
In-Reply-To: <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 16:09:27 -0500
X-Gm-Features: Aa3M54rfLKClbSlFRP5mXJ5Tv2oP5pg-qkBA8Rnn_nuo8mzPpYyyVm8gUoDJtqo
Message-ID: <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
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

On Mon, Dec 14, 2026 at 1:48=E2=80=AFPM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> First of all the worker must only be sheduled after the reset is
> completed, if that isn't done then that is clearly a bug.

Right, amdgpu_coredump() queues it from the timeout handler before any
recovery has been tried. In v5 a separate patch fixes that:
amdgpu_coredump() only captures the state, and the worker is queued at
the end of amdgpu_job_timedout(), or at the end of
amdgpu_device_gpu_recover() for dumps taken during the reset.

> Then it is correct that we should hold the read lock, but we shouldn't
> drop that until all VRAM reads are done.
>
> Otherwise it is possible that a new reset starts while we are still
> trying to dump VRAM.

v4 held it across the reads of each IB but dropped it in between. v5
takes it once and holds it until all the VRAM reads are done.

It still has to be taken after the VM and IB BOs are reserved, and as a
trylock. amdgpu_userq_vm_validate_and_restore_queue() reserves the root
PD and then takes reset_domain->sem for read in
amdgpu_userq_map_helper(). If the coredump worker took the semaphore
first and then waited for the same root PD while a reset was waiting
for the write lock, they'd deadlock.

A blocking down_read() can deadlock as well: amdgpu_pci_remove()
flushes the coredump worker with the device lock held, and a PCI reset
takes the device lock while holding the semaphore for write. If the
trylock fails, a new reset has started and the dump just has no IB
contents.

Matt
