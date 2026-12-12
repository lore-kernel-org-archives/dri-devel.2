Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31CD606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cF+G9t8S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2534410F0EC;
	Sat, 12 Dec 2026 23:07:44 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26DE810F0F7
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:07:38 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797116856; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:m/RJL3D5w5xrtDEhdOGmDqBK494N
 MLDvYdu4VCflu8eChjnj4K30Fay7rFLoVQ1mRxnqRwlD99pkul0+rJSF84lLf95zbbZZMTRrSkK
 DwR6BGCuTE4z5T7jb3huhJR3R0nif4SrXNMfYEGNkG32NjPpSuSNSCiM9fObjUgZXZMPGdmW0/2
 1V6VXB/KI0qARo7MZSvyLP0uEstyL73wr032BichvdDLNnAL14Ao9WM7Jr+5UzpQx6bxr1IrCQa
 2zm8UQ1XW/OHbp8MNofENy0sHpMf1twmkO0x5MB6I3aU15Pv8oV4Pua+7OstBcLmL4Z0x6ggyxc
 s3sbExHO+Yrgqw==;
Message-Instance: m=1; h=sha256: Ogfxy7X3FYA7MZUp9APDmKa5NFRlfSEJuB1oKaL2Cf0=:
 +Sfpv4SeILg7fogE7+2fu6rjMmEQM2lIfCoVl2q0Yyg=, sha512:
 uWZ132djiFU/jkRVywcHqAG+pJ5wrZo7Iduuty11SglieyjN5FM/cZ/gOF57cw5rW0V/3mG8lK2fT00m9AcVWA==:
 i+XnCf0kh6DI+BvBLlcuPLpw0mNinRTBgiXIJDx+LbBzwCAuzx9abNqp9F77sVL12QDAEgDUU8r+dZk61/k59w==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797116841; x=1797721641; i=deller@gmx.de;
 bh=YBbAO2pkSnOjy3HcyfC+pwNbhxpZoLZ0ZgdST/NRrXE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=cF+G9t8SR1JLUPzkhm79gUfCiff83xZfF0oYj2PhMp16f2X9NIPWjFDvfmnF+eUX
 oXRRWVrKNU11Wt4M/Jk4Ai/EXDaLb+z0McFvZBFioeqrfQEfNTF7Urp9haWa0Zf5r
 Xhp5AUB+kV1qLYObz6lSVnbiVQ3zW3fKq+8okzlGZgsbJd60ztHN8cGUDz0HKrl7+
 IyCyNliZEmuquy2p1S1KfhC0cCPJIaatguuubew+xISZB9Oj83YGX7d7OvpG8y/9P
 NdCMD7G4m80aZP7hfdeWGrLM3DpCeJswWk3w3eO7h3B9LejcnI+34D+OsPdMoKmUd
 uMXcS8GerbBvl+SjJg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MJE6L-1xs83e1BXf-00KhKm; Sun, 13
 Dec 2026 00:07:21 +0100
Message-ID: <2e01ccf4-ac98-44eb-a77f-3f906e5c6b08@gmx.de>
Date: Sun, 13 Dec 2026 00:07:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] fbdev: radeonfb: set pdata->rinfo before registering
 backlight
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, benh@kernel.crashing.org,
 linux-fbdev@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
References: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261212041703.2912182-1-yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:1FyAvfKyAOphZX87wphTpMGnciRBvIOAekIxgCHafP1qqVFelZ7
 4wRxNRv08L5Uf6fOmimw86Knl4gBuGD1gw7oOJnd2d0skNmaRuyh2biSs1gXwiDG7BkOu2W
 mfyDr/twMKGqqvxdimA97jfhQuw5ck3C2oOIoYtlxTirkkTtC4elMlsDgOzX1DlTb88BBQu
 MOBuVV7sv/wIeU/5IqBlg==
UI-OutboundReport: notjunk:1;M01:P0:GwfBZIOAeYM=;yjN3k7xyk1mWmI6NhqyvmAN/q/Q
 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
 ynI=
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 05:17, Yuanfu Xie wrote:
> radeonfb_bl_init() publishes the backlight device with
> backlight_device_register() before it fills in pdata->rinfo.  The
> private data is allocated with kmalloc_obj(), which does not zero
> memory, and the /sys/class/backlight/radeonblN/ node only accepts
> brightness writes once backlight_device_register() returns (bd->ops
> is set just before that).  Any write that lands between the
> registration call returning and pdata->rinfo =3D rinfo executing runs
> radeon_bl_update_status(), which dereferences the still-uninitialized
> pdata->rinfo pointer and reads rinfo->mon1_type.
>=20
> On a KASAN kernel this surfaces as a slab-use-after-free read; on a
> non-KASAN kernel the same read mostly returns silently with garbage
> (the pointer almost always still points at mapped memory), and faults
> only if the leftover value is NULL or unmapped.  Observed on 7.3.0
> (x86_64, RV100 under QEMU, reprobe while a writer was polling the new
> sysfs node), KASAN build:
>=20
>    BUG: KASAN: slab-use-after-free in radeon_bl_update_status+0x45/0x4a0
>    Read of size 4 at addr ffff88800a30b7b0 by task sh/81
>    CPU: 1 UID: 0 PID: 81 Comm: sh
>    Call Trace:
>     <TASK>
>     radeon_bl_update_status+0x45/0x4a0
>     backlight_device_set_brightness+0xf9/0x1b0
>     brightness_store+0xb6/0xd0
>     kernfs_fop_write_iter+0x1d7/0x280
>     vfs_write+0x602/0x7d0
>     ksys_write+0xc9/0x160
>     do_syscall_64+0x116/0x5f0
>     entry_SYSCALL_64_after_hwframe+0x77/0x7f
>     </TASK>
>=20
> Move the pdata->rinfo assignment, together with the pdata->negative
> computation (which depends only on the function argument and fields
> that probe already initialized), ahead of the registration.  The
> registration-failure path is unchanged; it only frees pdata.
>=20
> Fixes: 5474c120aafe78ca54bf272f7a01107c42da2b21 ("[PATCH] Rewritten back=
light infrastructure for portable Apple computers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
applied.

Thanks!
Helge
