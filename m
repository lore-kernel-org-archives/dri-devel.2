Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA86606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 18:07:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMLwFv4u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74FE3112185;
	Tue, 15 Dec 2026 18:07:40 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A271D112195
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:07:34 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id
 2adb3069b0e04-5be3ed646a5so869360e87.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:07:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358053; cv=none;
 d=google.com; s=arc-20260327;
 b=Cq9tlF6MeBMqF6rlhjCJtdOKw4hXktTSxn3qy2rOOpu6NCR29I6LTcCZduqCLqrxyt
 LaUx7C5wyulqXVRrg9TcT+R8+zRRF4yi0VWR61WWcT9pUj0pA2PqEarGv3FnErG3XuFo
 /NJmlp1I8kbxiHP57Z4+avq/Qy9qgc5ak6szKi+tH721fNqlHcwpPrXTDIDG5rKUZJ6V
 PP0At6tf/LlImK4uD9H+l40GnD8LoA8pGhiv07SZUZ9iLDkA3gNbnRSV/+B4MCcrXCPA
 VRNPrMr+x74uUfqiFyJJob4AtX4EuUEHA8SjDVgFEoiTbAevR9XrtSpeAY/nbtfmBlLT
 z0Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 fh=YunkkLECee6ShHR2u+pStK968tRHzTR380/+QRgTj8M=;
 b=ZighqeMWFyAiY1YFWXZ3GdQ6Dsvmq0aEVul5B1vESf+oexDUVnr3IQl5sAcTohKmrs
 PHi6Z/Q1vX77BAAFFqgUWUyfpsPiL45jStp+k909IoLyGj+N0ZWTQNXIJyqrBDkKc7E+
 KaCy7+cd1FBX7vDD0yhpbnchWUSA8IH8k+qx+25L9jCoICEQlm6VlwY2Ev92o2/IiX+R
 JObLfWHE2JgklECDX1VimDgVVkEhzBADREbBkapwtI3BHv1aCHUvO5JzYrMt7fxbA60r
 KzARnO9evWmZZSY4aeJBlI4A4wgzx1SWnjA3GjI2S+e4R9CbdJn7ZTxsU5q1NanPxSin
 VboQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797358053; x=1797962853; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 b=yMLwFv4uWXzrpaEO/uj3wgAJcizq2iHrL6Gk+1cWiXg810ahjLtWSFS8e0F3ghrRWz
 41lBTsY9CbMgOFChbWbtGtj33qGoXiKk3lK6aqLcmsUoFgacEBwXsYPpiph7GVVSggHG
 PPGNTj3jYKiBlyL5lgqvBpVMrSS8kPGup3laUI7+tUx/sWCUoK/ZGfvX+3TOA6eNZbjw
 xUMXOiR+Iqh+cX1TdrD+IxJ+1qJzf+q00zKUmD5rXzPkdLwCt/VQ2ld6cbHFKr7oFuKL
 //7H74M4NH/x7C3e3mqQKhgzQWnpX69stkQ42ieEGxaBwKY/akvp0GsfEhRa4RxHckFD
 kl0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358053; x=1797962853;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kwVfEDuGPumYUJ8oj7sQmuTRoIodnHcZJemneo+6nh0=;
 b=wgZyCjlDxcGvP9gCevUaK+L1e4sw9yE6/rO4Pp4jenyxymdXQ1Y56W0BUmjIjHMawB
 R5gR+dRvEj9SfKiPd6NsoUZDxPnGPgFuFHw3X55FHjEuxRcGB9vi7eGHmg+kDZvFg+Cm
 QVsDrZhS7bPoVif0Rf/awIuioi+DUVyJ9dZELD6nDFh2FNwz294P8l7ckG1RZQ13dJ6r
 WCQwoZTxHMZ2VkQVIc2Q5loOuHBmqFDQhfT/W2Kv/2Fnr7vcilaMIhKzewdfcVPAfR08
 jf0SWhh4Sb4n9P6l6RAibt6PFWWpMjT76DWBQGQ7nxhXhompOpsRPNCtpsdYxnR+/QJs
 vnUg==
X-Forwarded-Encrypted: i=1;
 AL+hErF2VxsdCOs+GPcz5ByLcnylMZO6//rUsa1Msgvsi2zhzGjxuIuPCJUDaOx3Xmrz7PHPrEVepCmrWqk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHgcyj5JP3grgHhegFzJDN5TytJczMuUb9im7OUvyLx+n5U0CDj
 NAQqey5AlqERMha5f+NZHaSHTmuL4utFlcIGdbrWHvuTFvuXn8GelUY7gMDdmKUkLH+mLi81YYP
 Y2bPI5sRFtdKKvIscuGhaWS7HmdlG7OQ=
X-Gm-Gg: AZFdTZcwC5ZkOr4OkXLBqgjRn2bcDIWdixLrsK+JsZz71PMG5bdm9IAaGS+jvlfQxX7
 0VKH302GX5xWdRO4DTQkixxoSWPL2LBwHrwz7UOzReyWk4H0pOYiY1dkgOCffverGWSdCYUuqs2
 KcnToJnkbffSjEMswYPUejD4WylivDTB5kyRP6eYjQTI5LsA3PF6Cpxj9vCAj5p7URDV2jjFBuv
 F7SEe91RsN7l8kzj+/PAS6KPRl41ioGQGISEWxfCibRxbao0ryvXKibaggyv/I4rh7E7MAs4s36
 xYd+vE2RREi9+63TMP/gzyKbNnSXLCx1DQxTPwSDNkD0QScAvWDyUqP56NN+4QEjT1OiFw631NQ
 RtY/E4AN4JZMCMjCGi2l0Gjtu8d7Emymc+42DjgZSXVRrjF6F8dwLHhmwDDvGr/0zedgAW2nOxi
 rPK5Ae3RyFVQ9m9L2VIthIIituHPkIJgf4T3y+AVDoJKzjXy7pM28WrvtFFvVpRLlSsK92SqY/L
 tQhBygh+xbJ1jE292hOCzy+IFuBAvV5fA==
X-Received: by 2002:a05:6512:32c9:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c51894d2f0mr2854450e87.22.1797358052215; Tue, 15 Dec 2026
 10:07:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v4-0-e9f6e2f55a06@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v4-2-e9f6e2f55a06@gmail.com>
 <c29076b6-0375-4c03-a361-45d4d4078956@amd.com>
 <CAEdQ38FZ_67DXCL5PwchAru3_OgJtxZQO9UPuA4giY2z5T4iWw@mail.gmail.com>
 <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
In-Reply-To: <a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com>
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:07:19 -0500
X-Gm-Features: Aa3M54pM21iG73ulFBwpuBeyuoYai_OkbXwtkiAgcUkkPTb-mnXDHztR22ytRu0
Message-ID: <CAEdQ38FwrHdLCi27JVqgi=owg0uu6Ldg2bY613xyaCTRf_sHjA@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 4:54=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
> We can't wait for a worker which holds resource locks with the device
> lock held even when you convert the down_read() into a trylock.
>
> That is just fundamental broken as far as I can see.
>
> Is amdgpu_pci_remove() already called with the device lock held?

Yes. device_release_driver_internal() takes it before calling
->remove().

And the trylock didn't fix anything, because the worker still waited
for the root PD and IB BO reservations in drm_exec.
amdgpu_userq_vm_validate_and_restore_queue() holds the root PD while it
takes the reset domain lock, so a PCI reset holding that lock for write
and waiting for the device lock completes the cycle. That has been
possible since 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the
devcoredump").

v6 has a new patch that makes the worker trylock the root PD and each
IB's BO, along with the reset domain lock it already trylocked. If any
of them is busy, that IB's contents are left out of the dump. The
worker then never waits for a reservation or the reset domain lock, so
amdgpu_pci_remove() can flush it safely.

Cancelling the worker instead of flushing it wouldn't help, since
cancel_work_sync() also waits for a worker that is already running.

Matt
