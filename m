Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99A4606A31C
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 20:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9GV4alv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3596910F630;
	Mon,  7 Dec 2026 20:11:34 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5AE1110F630
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 20:11:27 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f1a4443407so20812555ad.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 12:11:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674287; cv=none;
 d=google.com; s=arc-20260327;
 b=gzo/yZww1s9IyXzX/38N167PO1sshKIwg8aFOsIx0O0YdBN1VAJuKycSUwIpixYLuc
 SERGVAbss+lR2wEwswnkZlqimjepWfKjK24igbGUvyoUyGCMRwc3YSlyF4OUqDF6CBXS
 EWLi1GapaH4WfcB5lH59Wnm0+GyiB022ssdhNhWHJN+VdPfnxgWedEZNqKM+GY95QAXE
 Mw1EXcTQPAdbf1CcbItqsInfdAqu342sIReZFeau1CclIYRspo9UKPFxl4KGZyAfdepb
 A0SGujuiCeIU6XMqr3StZoo7EvdWyumWMK4sDM/jU/eghf0Y1XOKxi2RzFjS9r9cYpHF
 MC/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
 fh=1iLYAAIMhIxecM9ZijbvYUYUqdE0fHBN8WA4MewVu+E=;
 b=ZrpOG6eGbo06Kup2kT4MH8tFAOB3EaR6Bfd2DeQeZrLxndVm4te2zkRVT3r1Rfi+8u
 ileU/kaBNiG/azKW0TQTGnayBicw/KnrvpA8tVZVhdhsKo47pLt95vEv0aL1+cr+cVys
 SoXa1U0VfEP8DA/4+KdTqIPgNLN4gkfq/g/5CeGPmlraqfdHo45pA5IhUAhjPMhRoIEs
 EA8v7FBq+6nZKgqYmIHEx93QinIsw+BDil2V1WZF9i5aLl54Lo3iCk1ZMv5lpzAwd/fc
 hKNnHlRzr4B2m/FDQlvt66osFdli2Ymrnkp0O6CiW5QSjytMqW92pUCqa/9gWapRYHUe
 XKgg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796674287; x=1797279087; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
 b=k9GV4alveTUuybSoM7EW1nk/r5bOAu0dx6uuknBlwB13Z5Q2sxv/G3ewuYY2CI21Ya
 Hn1WCB5qfROrbqqJykoGu2wLY6JvAyqr4bPF/gxOklJ9rfe9y/gKYXDsH0n9VUAiepTy
 kGai2vxqIISPYAYX+j7rz2l8m4rZ9ZjuYrM4nzlNEBHa3JqLuid3DNFS/o6kqXO9khPV
 dobIg10lVGfR1eM59bmbTvD0dHKIyLORHtNxEg3OFapPLos1y0WT/BEmGNc7opjqmSCz
 hmHxNy+oA6DTH5OzrYZs7sVzUsu0BKcJknUvFbLVMjc/t5AqD3MQGrQzOwFq018r7ygz
 dDdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796674287; x=1797279087;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lx8uM5uHNeiO1XiSARs4JVSQxeM1iwOvQ5C/LZRWP/M=;
 b=SvL6r1E+c6jpSz53kedywGhbWwtHkkOob9WcZXvKKelrk2vZp0HKMH3VVlwn3evYpu
 Sd8A0tPPprEVDF3jvVurr/L6nwnUzvpbE8Yafp1uWo4kAJRxy8UU/GXfl5NFajLGPEOp
 S2S1s9KC2OMkvb2BN8o947Lv50kvXLyES+gJXwqZvueZKpILUQMwiU8rWJKiPmTbjml/
 ZqW5LsdBBvCPVxxTXE/l132JDdOJxMk3WLeCBD+kECenfID+m4x4lpGXIkzzezQiImoV
 F6VQ/cyleeomkt+iCEBZuxMYVZf3gsxQ3H9tLxqWHYPuqOieqwCpnxDrxYQpYaCCvmQs
 kMFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHzGM3dKrv+J+PxXqpA14LJDo0RX9BH5ql/5bvT0q0foe2608+rtP4ZDhf2V1dglhT5WjW7ZYwZYDA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhWOebeJvMtu0xkyGUiZYRg91i3jwhlyaPLKre6LeMcZMazv3S
 bOvHz5ZtPHu/Cng5Ll6FMOG1PBxs49LJnW2wYX3OuUCacZp/4P4g6HM5wJZBz0kiDE4sUnKgbqC
 KVlZrLrRkAOGPQq4Ze7Pnx5Zb76vfJsc=
X-Gm-Gg: AZFdTZeY1kZCmiE0o2PjTvcSPZfw+kp4/wyseIQ0S8c2fPyYmWXPsWGfGZFHftMjYHJ
 nE6+p7Rmyh6v71560KEJNyEA/2Z7hNHVdU5dUfU3VejXrnXHJloEBqKo8FYoYvjPutpJ4ItftSz
 fE4N2rr7XZHlqyZjHirej1EATyT/ATF68PQ2f6AEFKstFuMSCfSagCkJFPfT9B7Hxw+UnXM6PUP
 d5pbMhTkAYWBWjMyNIGmkHpj2N/+04qo/ZDHfSOv2dDDFpCYulaj8jhWlR/ZDDBpnBvDbEMvCtB
 6SgLDWNBBPhjuXq/t8WyW9yuUqhWWZoNK1FYqDRhS6N15f2XovawcUxcMOWvN3Gyb1gQNTX/SOH
 LEeFBkz483xGZKti0um38oqYU1Xc3CX7Vd6IEfQ==
X-Received: by 2002:a17:903:2391:b0:2e6:1828:59fa with SMTP id
 d9443c01a7336-2f1ba13d27emr119371315ad.18.1796674286806; Mon, 07 Dec 2026
 12:11:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-orangepi-gpu-v2-1-f68676f844eb@gmail.com>
 <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
In-Reply-To: <d148927af0eecb9cbe564f53fbccfd9b0980daea.camel@imgtec.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Mon, 7 Dec 2026 21:10:00 +0100
X-Gm-Features: Aa3M54pHgiTKtxZ0j9TSYYUetKOSFmSCrDK3KWZGz_lnsHiaUR_Y9RvVBnQNllA
Message-ID: <CABdCQ=Mr+omm9wbGOAibk-U3Ceo=cjzn=dm-H09bMjCo0Rot2Q@mail.gmail.com>
Subject: Re: [PATCH v2] riscv: dts: spacemit: k1: add PowerVR GPU device node
To: Alessio Belle <Alessio.Belle@imgtec.com>
Cc: "alex@ghiti.fr" <alex@ghiti.fr>,
 Luigi Santivetti <Luigi.Santivetti@imgtec.com>, 
 "robh@kernel.org" <robh@kernel.org>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>, 
 "simona@ffwll.ch" <simona@ffwll.ch>, 
 "imagination@lists.freedesktop.org" <imagination@lists.freedesktop.org>, 
 "mripard@kernel.org" <mripard@kernel.org>, "pjw@kernel.org" <pjw@kernel.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>, 
 "troy.mitchell@linux.spacemit.com" <troy.mitchell@linux.spacemit.com>, 
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "palmer@dabbelt.com" <palmer@dabbelt.com>, 
 "krzk+dt@kernel.org" <krzk+dt@kernel.org>,
 "spacemit@lists.linux.dev" <spacemit@lists.linux.dev>, 
 "dlan@kernel.org" <dlan@kernel.org>,
 "conor+dt@kernel.org" <conor+dt@kernel.org>, 
 "airlied@gmail.com" <airlied@gmail.com>, 
 "linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>, 
 "aou@eecs.berkeley.edu" <aou@eecs.berkeley.edu>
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

Hi,

El jue, 3 dic 2026 a las 18:15, Alessio Belle
(<Alessio.Belle@imgtec.com>) escribi=C3=B3:
> Is this Mesa version < 25.3.0 and if so, any particular reason for using =
that
> version (one that still has the -experimental tag)?

Honestly, I don't recall the exact Mesa version I had on my initial test
setup and I have since reinstalled the system, so I can't check it anymore.
I likely just wrote `imagination-experimental` out of habit. However, your
email got me looking into this and I ended up enabling the `imagination`
driver on Mesa 26.2.8 (most likely it wasn't enabled in my previous setup
either).

> Did you only do lower level testing like above, or also tried running com=
plex
> applications and possibly Vulkan CTS?
> Do you have a vulkaninfo --summary to share?

Initially I had only tested the low-level kernel bring-up path. After
enabling `-Dvulkan-drivers=3Dimagination` on Mesa 26.2.8 for riscv64, I ran
userspace tests on the board (with `powervr.exp_hw_support=3D1` on the kern=
el
side and `PVR_I_WANT_A_BROKEN_VULKAN_DRIVER=3D1` in userspace).

I haven't run Vulkan CTS and Wayland WSI swapchain creation currently hits
a null-pointer dereference in Mesa, so I tested rendering using the
headless surface
extension. All benchmark scenes (vertex, texture, shading, effect2d,
desktop, cube,
clear) completed cleanly without GPU hangs:

`vulkaninfo --summary` device output:

  Devices:
  =3D=3D=3D=3D=3D=3D=3D=3D
  GPU0:
  apiVersion         =3D 1.2.354
  driverVersion      =3D 26.2.8
  vendorID           =3D 0x1010
  deviceID           =3D 0x36052182
  deviceType         =3D PHYSICAL_DEVICE_TYPE_INTEGRATED_GPU
  deviceName         =3D PowerVR B-Series BXE-2-32 MC1
  driverID           =3D DRIVER_ID_IMAGINATION_OPEN_SOURCE_MESA
  driverName         =3D Imagination open-source Mesa driver
  driverInfo         =3D Mesa 26.2.8
  conformanceVersion =3D 1.4.3.3

`vkmark --winsys headless --present-mode fifo` results:

  [vertex] device-local=3Dtrue: FPS: 162 FrameTime: 6.173 ms
  [vertex] device-local=3Dfalse: FPS: 163 FrameTime: 6.135 ms
  [texture] anisotropy=3D0: FPS: 164 FrameTime: 6.098 ms
  [texture] anisotropy=3D16: FPS: 163 FrameTime: 6.135 ms
  [shading] shading=3Dgouraud: FPS: 103 FrameTime: 9.709 ms
  [shading] shading=3Dblinn-phong-inf: FPS: 77 FrameTime: 12.987 ms
  [shading] shading=3Dphong: FPS: 55 FrameTime: 18.182 ms
  [shading] shading=3Dcel: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dedge: FPS: 55 FrameTime: 18.182 ms
  [effect2d] kernel=3Dblur: FPS: 29 FrameTime: 34.483 ms
  [desktop] <default>: FPS: 56 FrameTime: 17.857 ms
  [cube] <default>: FPS: 344 FrameTime: 2.907 ms
  [clear] <default>: FPS: 848 FrameTime: 1.179 ms
  vkmark Score: 174

On a related note: would you be open to a kernel patch adding the
SpacemiT K1 GPU (BVNC 36.29.52.182) to `PVR_GPU_EXPERIMENTAL` in the
PowerVR DRM driver?
