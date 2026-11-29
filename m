Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D4D606A31C
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 13:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=C9erBynP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 372FA10E0FB;
	Sun, 29 Nov 2026 13:41:34 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C74F10E0FB;
 Sun, 29 Nov 2026 13:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1795959644;
 bh=AATlpRjuuUi0ETpL1iAvcFvbviLlIZF+JiakuhEe8Y0=;
 h=Mime-Version:Date:Message-Id:Subject:From:To;
 b=C9erBynPcmVpch02SJTxXmy1IlcOuGoxuhaC5gyOR3lFyLCWzw7VtyYul32PhEzml
 FseMsmwQ5itI/aR5fjcv99gUkfgarGbYkO8bsORpWXhbXv0rsLTZ0FV4j9Gl5ITyiH
 yZlxfIlK+eMfWusrqQnV+AfuKq4HcQgtLikKLrH4=
X-QQ-mid: esmtpgz13t1795959636t2dab1ac3
X-QQ-Originating-IP: 6szGsY5Q9GZlubcf4z3N7EZnyNDHrwrCv1zUjXRc8BU=
Received: from = ( [120.237.158.181]) by bizesmtp.qq.com (ESMTP) with 
 id ; Sun, 29 Nov 2026 21:40:34 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 9297754955585051613
EX-QQ-RecipientCnt: 20
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=cb9dbe2248c62c4ef2a97a73e0941cfa431a716e2961fbb22d6405517adf;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 13:40:33 +0000
Message-Id: <DN7QK1JOUKNZ.3CL5H25O5N27L@linux.spacemit.com>
Cc: "Alessio Belle" <alessio.belle@imgtec.com>, "Luigi Santivetti"
 <luigi.santivetti@imgtec.com>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Yixun Lan"
 <dlan@kernel.org>, "Troy Mitchell" <troy.mitchell@linux.spacemit.com>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 <imagination@lists.freedesktop.org>, <dri-devel@lists.freedesktop.org>,
 <linux-kernel@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <spacemit@lists.linux.dev>
Subject: Re: [PATCH v3] drm/imagination: re-check firmware idle state before
 runtime suspend
From: "Troy Mitchell" <troy.mitchell@linux.spacemit.com>
To: "Gyeyoung Baek" <gye976@gmail.com>, "Baihui Liang"
 <liangbaihui@linux.spacemit.com>
X-Mailer: aerc 0.21.0-reader-ipc4
References: <20261127-img-pm-autosuspend-v3-1-3a65ee22d9b2@linux.spacemit.com>
 <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
In-Reply-To: <CAKbEzntvh2jEzM01zta6G2jsZfqGn6ztjECb7ghe0-TPzyz6Fw@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: MLceTDIDNsx6PsDbQqW18W94/KbN3Vl0Q1PPr/J3InNvGmwR3WAAFkBs
 5PR1Vv6Em5OagraLaCEGgsQz00SJU6rSp0iHC1z50Hb4FynctaI+oHHMB/bCjGmIGD8x4MA
 m2ToW/fZwTmDbSkb64tIL2F+DFyqCC2I3mJBUBR2nNBz+sECIIS9g0xmYudATSiRNkT10hH
 XKyAWAELDrCwB06GvXaVMjZJR6l++/da00h6RMr7G4uGSpbXuO5gM5EltW5zzkts05Yxbpc
 6GltV40Jm0r7u3QEv8cLLy0+kA6CU30ahGLKCl//MAR3DGZhMtJlAs31r/l5RFsuFzVxEIp
 2BmEgrkGDVLDg3/wZ8RC/NFlCHyNWGcPt2askgeidJnF3h0vmIpBK1NmO5ahjas0W/iBVM0
 Ry86L8F6WYBswezIZ3vxibRy2rNqHBPclK1z6B8HN+TpjzBZtsbB6Z93fG6IxaziyuOTGHZ
 YhD0/jrg1bKRxU41s7i1mL0puwGU+AweZ2sWsOMZ4gDXzuWUZDq4NzlPZ1Z29t4oZX+Q+lz
 Eq5k/7MRMyirGucB/T3s6JkoVwmeJhq4sAVoRXR/XIF/qKUHRKITOjHbyYyWAt8jk5VT2e4
 1usSdoXIttJ1LVO+kHxlccagXXV5Zg/fG9zhlFtwzuMiszjFlJ8mtEu/hRCrBKJxgp8ikUR
 6NUX6s1N5Mdq33Ok2a0uM0OiBI/a84cWrEqclAOLr7Q911MGxiegG4By3E/VWn3XTNoIUkQ
 TAwVtCV08IH/eyAUtyyNEv8zFGt0J5BXDj6JXHBsIWZZ5GXruoIGHqMGdlQRrLjTi+5tJP6
 eXE0Q48o80kAvDjrjZigCTTx6nj/WrVlGCzpGhKfDHa0fHOBnMeea9P+FYyztejH4EgZFdZ
 K2L4/vRxR0TYYQ7XICo6UVnAH9B+JDeaUyYoT151TOtGE8+V85NlHz1iCmJnD7pzsy6Ytvr
 B0FkEAvReUtbi9Bm/J3tsm1ZYIQscaHKlIjpLupCCM9aSZDzw30Xwfj5sjU8d0DWMYp/49s
 yW5FuLaneEb3DdlPcRC5fgNyh5WFTnxKB7ZlS2yY6ujVYGOVmV0CmG6Pcg3wZUcgba8pAoq
 z9gS8wY+35kXJQgA5f9U5Gzyd1oyxLo+U1+Df4rdLX4/pNJbfPmjBy0odk1zeBBnyFaRZAS
 J/Et
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--cb9dbe2248c62c4ef2a97a73e0941cfa431a716e2961fbb22d6405517adf
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

Hi Gyeyoung and Baihui,

On Sun Nov 29, 2026 at 6:27 AM GMT, Gyeyoung Baek wrote:
> Hi Baihui,
>
> On Fri, Nov 27, 2026 at 12:41 PM Baihui Liang
> <liangbaihui@linux.spacemit.com> wrote:
>>
>> pvr_power_device_idle() rejects runtime suspend while the firmware
>> hasn't reached ROGUE_FWIF_POW_IDLE. The PM core doesn't reschedule
>> idle notification after rejection, so no further pm_runtime_put()
>> arrives on an idle GPU and the device stays powered indefinitely.
>>
>> Move the idle check into pvr_power_device_suspend() and return -EBUSY
>> after pm_runtime_mark_last_busy() so the PM core reschedules the
>> autosuspend timer and retries until the firmware is idle.
>>
>> Factor the power-off sequence into a helper and call it from the
>> removal path with runtime PM disabled, bypassing the idle check.
>> Power off before destroying the job and free-list ID arrays, since
>> the IRQ handler can still process firmware commands during shutdown
>> and look up free-list IDs.
>>
>
> This looks like the right fix to me. However, testing it on J722S
> exposed a separate, pre-existing issue:
> - The firmware doesn't seem to report ROGUE_FWIF_POW_IDLE after boot
>   until it has processed a command.
> - Without this patch the GPU just stays active after probe; with it,
>   runtime suspend is retried indefinitely.
>
> I've sent a fix for that separately [1]. I think that one should be
> applied before this patch. With both, it works fine on J722S.

Thanks for testing on J722S. I don't think this patch depends on [1],
though. The post-boot idle report is a separate, pre-existing issue.
So I'd leave the order to the maintainers, and Baihui doesn't need
to mention the dependency.

>
> Two minor things:
> - The Fixes tag seems to be missing (as sashiko suggested)

Agreed.

> - The reproduction steps from v1 (repeated vulkaninfo on K3) are no
>   longer in the commit message. It would be good to add them back, so
>   it's clear when the issue occurs.

Yes, below the --- line.

With these addressed:

Reviewed-by: Troy Mitchell <troy.mitchell@linux.spacemit.com>

> [1] https://lore.kernel.org/dri-devel/20261129-pvr-fw-idle-after-boot-v1-=
1-f56572cc8f4c@gmail.com/

--=20
Troy Mitchell

--cb9dbe2248c62c4ef2a97a73e0941cfa431a716e2961fbb22d6405517adf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iJcEABYKAD8WIQSL4Ay2cExaPXAQcU2YCe+A+TM0LwUCawwrUSEcdHJveS5taXRj
aGVsbEBsaW51eC5zcGFjZW1pdC5jb20ACgkQmAnvgPkzNC+DOQEAlu4B7Imqs7Iy
jPCjabDoHPwD+wUb1tOXO341Y5FkufwBANZmmLcfgeI7dwmBpBon9BaB3EFbtgfk
79CTleJ6KpEH
=KUNn
-----END PGP SIGNATURE-----

--cb9dbe2248c62c4ef2a97a73e0941cfa431a716e2961fbb22d6405517adf--
