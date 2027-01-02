Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D05606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ipv4fjJU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1D2310EAF7;
	Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A728E10E1C9
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 04:36:38 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b86bbce3d1so9819267a12.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 20:36:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798864597; cv=none;
 d=google.com; s=arc-20260327;
 b=VfTFRpFNbJuYs5bFlNxO2yHdIFwRbASq6u7gzl7pmZX4Kga7RUkM2wkX1hUrPnPmR3
 27l+ZJT7cWL4TpP2XCyXcZ2bRn+B7+G2tzU3k1o2vPywzDA+Ek6dc4c+kxdILN3lJT2p
 iDmutbWBpLk52xV3+9G0wGCm4MabQNPrU4cFXpqxgw8uX4g5oKnfWfGRRQqNd8MgSFln
 q5i/IrxmqsArnz65oKYuamWy3YEIr/5MlDK+dhCzX11Ce0r/czz7REAfRDkJL1sTmNPa
 ReUIsjEMipliUF3gWeRezHw1E19xZZhHMlF+WwXA8pPo1AAQN+95vUzCspiMMxQxRGzP
 dS8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=uAmvEp2Yg4xUMFIXGQvgkAwfoTE/ZGYwXZImY1j866s=;
 fh=gCDW+wZGHu0sogIDtOHczDHCjXwritkGfxu5KQMGmKI=;
 b=deTasOFFzLhzzG5XoNgznEMzHhh2m1H2HYu+t3VGbW0Lq6tHv0KQvzuOOoekeGPIlV
 llpZQRFHcs+VYpE840Z2Dt53rsuYG/VHs/cwKiKtFvtYEOW7bwU1WCnqnIpzEvk/y6By
 MgcbIrEZiMC78naxKEkApkEh1ZISxpN+p0vNtpen6NI0ocrDV6fiW6xxnEP4cI+Wzcf+
 neAfb2z/5tHnTC93OoKhPnK2GwLKH8L6pgbntdJPldmEEUPyfZAzYTYorzOm++Rkgh7v
 qHPI18P99A4vmr/eNSHr46HzkKVKmluVV6qssS6jlKkrmZuxpjpDMbElPIeVYBBu6nR/
 x43w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798864597; x=1799469397; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uAmvEp2Yg4xUMFIXGQvgkAwfoTE/ZGYwXZImY1j866s=;
 b=ipv4fjJUmzhCPX7+SEzOHAAZBUGxejaDlzeC5duYcd4MTvEXvfOVzarG/d/QPFDRCq
 iJv3rH2LNqKk7zLTuwW5c0xr0eQGP9TTNnzonU5dPyLw259bJeJqvzJPoCaXV8IqAAHK
 IXDpnD4ZlqwswsWT5/IK1EDwet16+kWoiJ3SaHi2tW+wcrfpDj8d1K5zHPregsHn8Izk
 +s3IZQYzsEssBF3VRTdz8cE99BDEVIepMItRvvrJnoBm7rc/nSgF01Xr+F7N9ubJ6WcX
 Chip5ZvNe5DFL+MT7R2pfOQA0mk52ktuCWC7/BJqyz9jHRobtyl1KkCHEQvh0texXQWl
 tDjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798864597; x=1799469397;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=uAmvEp2Yg4xUMFIXGQvgkAwfoTE/ZGYwXZImY1j866s=;
 b=OHwJIhjZ7D3RbDDKrgOIEJJuQB2MePdpHvIseZgi2piG3fP6ew9hkOqTjk+NMPQxtg
 BNhXr3qGR2qd/qn7THmGRWfbCcc6Wn8mXx57/qXDvi1uhrVSr0x63rvB/wRyJs60X2uT
 D/DGZZJRRJV5zsO2pMn2r8Q8acZbRHhPTIyVs8SY96cB1/01hhu6bFDc4w34A1OZqAvr
 NcvTEm31xl/jrwyp+/WHVWBHPllQMYs3uQ+KqIA35feXHGxdOPfoQreaSG7AeyUEz+Li
 iUatSG6ccerOQwmbdVsYVqV54FedDxHWJ8TdPsCxwPOIbMVXlkivnpUVSIBDAsjwxIBT
 BE6A==
X-Gm-Message-State: AB4q+uEWYBfsyJf0inL6Rek6IHbQdr4/JhdKANrbvprjf+/MBDX5GWbW
 pPTfjzNRmQEx0gMuTUIzwvStNg4k2Cpez3q7BaZLZ4iJ0jUUkhlUd3K638jitPleQXD2SrZGbvo
 ZlqecyN2+io/bGRdVY9maLz6Lvit/PDc=
X-Gm-Gg: AZFdTZcbGQPKDfHuF9QuR9PHC7OZccqcf/jBWKt8bCTwsxQsGDD73bLusKd+hNKEnRD
 yDr8SDkbYCGnoznO1sEubymi+cALvRCDBLYB6cYRpXPY8UVVL1xl6EpSKX7cb6njP+DK8Y991NU
 HLZHyT2r0D4WKUXWL+QqQP0WkhUHfadTSExup43M0QxJzNdAvaZVjaN8rbENYmX9BIe7wvPRoBm
 DN04zRKWcI4lRqgL93ppkQN4yiLgJgQvoWQaT3PMLrlTNxa0+yGwdhQJEyF+XhiM/WeDSxkAytf
 FEmQtjrtMZ2oYo9LN58HhehePDYz4x2Zq024M7jx830S0+7IFadXTWhYsu9DdN74VdPIRJWIWbJ
 PYtlW5uUITPvbq/mgX15Sg5Fiu+o/yf7TGEUcFtDEgGMu8rTq6bEXqio0Z1HLtoeY+QURcQW2U0
 5bm0Y4hOO2mx3p
X-Received: by 2002:a05:6402:1f8f:b0:6d3:7958:23b8 with SMTP id
 4fb4d7f45d1cf-6d379585189mr17364412a12.5.1798864596913; Fri, 01 Jan 2027
 20:36:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Wald Ps4 <hwkleinanzeigen@gmail.com>
Date: Sat, 2 Jan 2027 05:36:25 +0100
X-Gm-Features: Aa3M54qwj6BpmHuqrBEdgSLiGx1gzKwaKNxlQc3W9_ELHJHGF0u7aN6J8a7Si5Y
Message-ID: <CAM=LXK3jMLpo9k=dG_X8HPXHXF6178f97KMzFR8zCsgSvJs2SQ@mail.gmail.com>
Subject: [BUG] accel/amdxdna: NULL pointer dereference in
 xdna_mailbox_alloc_channel() on runtime resume
To: Min Ma <mamin506@gmail.com>, lizhi.hou@amd.com
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000004c4f6d06640ecdd9"
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004c4f6d06640ecdd9
Content-Type: text/plain; charset="UTF-8"

Hi,

when a process is killed while its command submission wakes the NPU,
amdxdna oopses and the NPU is unusable until a reboot. A user with access
to /dev/accel/accel0 is enough to trigger it.

Hardware: Ryzen AI MAX+ 395 (Strix Halo), NPU 1022:17f0 rev 11
Kernel:   7.3.8 (Debian 7.3.8-1~bpo13+1)
The same code is in mainline (checked at a79543c10b20).

What happens:

1. The NPU is runtime suspended. A process submits a command, so
   aie2_hw_resume() runs in its context and restarts the contexts.
2. The process has a pending SIGKILL. The rescuer thread for the mailbox
   workqueue cannot be created (-EINTR).
3. The error path uses MB_ERR(mb_chann, ...) before mb_chann->mb is set.
4. The oops leaves dev_lock held. Other processes hang in
   amdxdna_drm_close(), in my case also the one that held 73 GB of GPU
   memory, and the machine did not shut down any more.

  workqueue: Failed to create a rescuer kthread for wq "xdna_mailbox":
-EINTR
  BUG: kernel NULL pointer dereference, address: 0000000000000000
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:xdna_mailbox_alloc_channel.cold+0xd/0x22 [amdxdna]
  Call Trace:
   aie2_create_context+0x2b3/0x3d0 [amdxdna]
   aie2_hwctx_restart+0x3d/0x160 [amdxdna]
   amdxdna_hwctx_walk+0x9f/0xf0 [amdxdna]
   aie2_hw_resume+0x44/0x60 [amdxdna]
   amdxdna_pm_resume+0x3c/0x80 [amdxdna]
   __rpm_callback+0x44/0x170
   rpm_callback+0x44/0x50
   rpm_resume+0x4c1/0x6f0
   __pm_runtime_resume+0x4b/0x80
   amdxdna_pm_resume_get+0x23/0x60 [amdxdna]
   amdxdna_cmd_submit+0x15c/0x500 [amdxdna]
   amdxdna_drm_submit_cmd_ioctl+0x8c/0x200 [amdxdna]

Introduced by d5b8b0347fa8 ("accel/amdxdna: Split mailbox channel create
function").

Three patches against 7.3.8 are attached:

  1/3 sets mb_chann->mb before the workqueue is created (fixes the oops)
  2/3 suspends the hardware again when resuming the contexts fails
  3/3 allocates the mailbox workqueue once per device at probe time, so
      resume no longer creates a kernel thread

Test with all three on the hardware above: 108 processes killed 0 to
91 ms into a wake-up of about 130 ms, while a second process kept its
own context. No oops, no hang, and the second process got correct results
every time. The unpatched driver crashed once, in normal use; I did not
repeat the test on it.

Not tested: each patch alone, the new error path in 2/3 (with 3/3 applied
it was not reached), AIE4 devices, and mainline. 1/3 and 3/3 need small
context changes there.

--0000000000004c4f6d06640ecdd9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi,<br><br>when a process is killed while=
 its command submission wakes the NPU,<br>amdxdna oopses and the NPU is unu=
sable until a reboot. A user with access<br>to /dev/accel/accel0 is enough =
to trigger it.<br><br>Hardware: Ryzen AI MAX+ 395 (Strix Halo), NPU 1022:17=
f0 rev 11<br>Kernel: =C2=A0 7.3.8 (Debian 7.3.8-1~bpo13+1)<br>The same code=
 is in mainline (checked at a79543c10b20).<br><br>What happens:<br><br>1. T=
he NPU is runtime suspended. A process submits a command, so<br>=C2=A0 =C2=
=A0aie2_hw_resume() runs in its context and restarts the contexts.<br>2. Th=
e process has a pending SIGKILL. The rescuer thread for the mailbox<br>=C2=
=A0 =C2=A0workqueue cannot be created (-EINTR).<br>3. The error path uses M=
B_ERR(mb_chann, ...) before mb_chann-&gt;mb is set.<br>4. The oops leaves d=
ev_lock held. Other processes hang in<br>=C2=A0 =C2=A0amdxdna_drm_close(), =
in my case also the one that held 73 GB of GPU<br>=C2=A0 =C2=A0memory, and =
the machine did not shut down any more.<br><br>=C2=A0 workqueue: Failed to =
create a rescuer kthread for wq &quot;xdna_mailbox&quot;: -EINTR<br>=C2=A0 =
BUG: kernel NULL pointer dereference, address: 0000000000000000<br>=C2=A0 O=
ops: Oops: 0000 [#1] SMP NOPTI<br>=C2=A0 RIP: 0010:xdna_mailbox_alloc_chann=
el.cold+0xd/0x22 [amdxdna]<br>=C2=A0 Call Trace:<br>=C2=A0 =C2=A0aie2_creat=
e_context+0x2b3/0x3d0 [amdxdna]<br>=C2=A0 =C2=A0aie2_hwctx_restart+0x3d/0x1=
60 [amdxdna]<br>=C2=A0 =C2=A0amdxdna_hwctx_walk+0x9f/0xf0 [amdxdna]<br>=C2=
=A0 =C2=A0aie2_hw_resume+0x44/0x60 [amdxdna]<br>=C2=A0 =C2=A0amdxdna_pm_res=
ume+0x3c/0x80 [amdxdna]<br>=C2=A0 =C2=A0__rpm_callback+0x44/0x170<br>=C2=A0=
 =C2=A0rpm_callback+0x44/0x50<br>=C2=A0 =C2=A0rpm_resume+0x4c1/0x6f0<br>=C2=
=A0 =C2=A0__pm_runtime_resume+0x4b/0x80<br>=C2=A0 =C2=A0amdxdna_pm_resume_g=
et+0x23/0x60 [amdxdna]<br>=C2=A0 =C2=A0amdxdna_cmd_submit+0x15c/0x500 [amdx=
dna]<br>=C2=A0 =C2=A0amdxdna_drm_submit_cmd_ioctl+0x8c/0x200 [amdxdna]<br><=
br>Introduced by d5b8b0347fa8 (&quot;accel/amdxdna: Split mailbox channel c=
reate<br>function&quot;).<br><br>Three patches against 7.3.8 are attached:<=
br><br>=C2=A0 1/3 sets mb_chann-&gt;mb before the workqueue is created (fix=
es the oops)<br>=C2=A0 2/3 suspends the hardware again when resuming the co=
ntexts fails<br>=C2=A0 3/3 allocates the mailbox workqueue once per device =
at probe time, so<br>=C2=A0 =C2=A0 =C2=A0 resume no longer creates a kernel=
 thread<br><br>Test with all three on the hardware above: 108 processes kil=
led 0 to<br>91 ms into a wake-up of about 130 ms, while a second process ke=
pt its<br>own context. No oops, no hang, and the second process got correct=
 results<br>every time. The unpatched driver crashed once, in normal use; I=
 did not<br>repeat the test on it.<br><br>Not tested: each patch alone, the=
 new error path in 2/3 (with 3/3 applied<br>it was not reached), AIE4 devic=
es, and mainline. 1/3 and 3/3 need small<br>context changes there.<br><br><=
br></div>
</div>

--0000000000004c4f6d06640ecdd9--
