Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC16E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcCFbnsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3441710F3A2;
	Fri, 25 Dec 2026 09:35:43 +0000 (UTC)
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com
 [209.85.215.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52D1E10E11E
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 07:22:36 +0000 (UTC)
Received: by mail-pg1-f170.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so1099218a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:22:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798096956; cv=none;
 d=google.com; s=arc-20260327;
 b=sa+KvWBd9DyLpBLbvuZOtp+369oeeS9SD2yg0tEcnLHSdBO5uIwWgKcAH/QeWFQbvi
 KJnhagHScfImkuSL/DefsDz2wcE53de1kTX7kzRHwbITPP+EFnBH3egmZoSkrHZjjsNy
 Xp2Pvl5WXmi85UtlEHwQXcQexuGKiojIAwW3Zw3jtfOD0Dtc+U9XBCrepyxgdRgXcFaz
 aNXuF2qc/bQyZT6fOT+UqQGngHZddiI8X0nUrq7gjG7QC52H1CIdpv4biGBLIXrwmM39
 /vHDYwcKvKJUVl8Dvv+/7/e0IjiN5nxHfOTrBiOqg6K9N6Ot8DEOlYsy2XnsozpbYwNy
 xjPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 fh=kwu0bQc2k/sF6FvHie0vfJxs+rxs9g/dLazXi+ArNsI=;
 b=V3kGWnWcLV4pqJ2Yk3KaD3fW1ejUMQiWZmtzuV7bvvk7rQmzM3+O5dovLEN6M8XqRd
 Ail4UZTaYktnsV5tfl2dOLwG9T4NO7KAwB07ePTsWezIBSZAzQhAS5ZcMfYQ4PJnM+XV
 ttfNnttAlP0h7T5bL7eRc99kLUxCC9jiEEoS2QMim7ulMkoUc+GWkzRC2UodnEBCU5CC
 Pw1hBiP9ZBDzrKXL6XH8t3JbtQH3bFgppLgnvrs9RkbcQ96EikazMTtquJzbGCrmI0UL
 9vpnOh05czmoAdvKRf9kBCK24lR6Kxm5pBM/L/apzJy6TJI3Df2M0yXSUoQMAZ8vF+qH
 ec2w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798096956; x=1798701756; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 b=OcCFbnslYs92TEl0+c91t7rN1t1MvGZdp9onfvknsIgwTB8rKHnkKSQiJf4RDIXhAC
 DKGtzqzhGfQIOuilhs1ftnnsuR0Zk66lirrErhcWGUOr7LpZkdrIl+DJUz0iuaY0gH1t
 mrBV7OnDSCGdd82TklQXRbf8v/ohHdn27DIkoAwoq7z7J4VdX2FvNjzyD5YJDz/ihgnh
 2IHYHwp3DEFi2rj/PmtlqPt2YN0dX4GcwEkyKh5V+gK2XpSrOOfRqSrt5bcp2OHmu/nT
 jzV84BTO+pUXvW2GkLxwp7sl06NsJbqqpbrrs3UJ403qgrtOGaa2E0xDvdmllL8UGWTK
 UN1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798096956; x=1798701756;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Ph2z+PFbHPMZYS9LFWaAhGI9yKdyRowo8V3j6d50pCY=;
 b=s195rQ50pjc6Jh1ahfLXrNqBbhBfkhPQ+JckzO3IqTIwilMImcFJfcRlElGM416NWK
 lBL+d/y6c6lt0cgCxMwQVe7xNhMUrczTn5bz7c1yYZ1DFi5yTAEUWwsB4u9W97KM5Xhe
 78tWNs01oAewdUBq/QpJh91aCkDomwMK+6DWMd+55BLUR0Q0ITYUgZ8/wNhgvvcpK5/+
 hMAG+xMSASRw1DsXcqvo6RZyVKtYfgMzIdfSov4cKZxNA4g46oCFKd42bD0CKiGZ7jU2
 atWfqDmdsKaTrbFS97/L7GZrmH+T+doMxtOqEZNR9AECtkL5z9a3fwA6eP+fTo34HweV
 XnKA==
X-Gm-Message-State: AB4q+uFar3NKGYsw9i0wkXV8YGW6T5hZSqQK2/3Z4wPtnNDQjcAjI3b/
 33suW+C673YMfbzQgpCoRKl/xRwFGZdMCT79VagZKD4as4KIE7/W2O/72C8HMLz74Ka4eYCQTlw
 hC+7Zs4AGKhtyNf4IzisFZfgQsxT23XbBAGzrWyLE53ZWI6E=
X-Gm-Gg: AZFdTZcVpWdzydD5iBZIysBuffdkIjeigMXmqsthKmMV8zqTULwptGmJ2u1hXjuLh+o
 Du9LrSHNk/c2MFfs9P00tpgy6B3dX5ZN53Pfp3v0ya1fRrPwGtS77IN9x5mbjYljiGVzB0oFZGX
 a87co4n5I7PKPpqSxWj4jyXj+eDsTf3jezppb7PjMBTafOiE98i8p0ADzxIBWl9Fa2rNW06pNMW
 8XSumNVh9ivFgyiVTgoRbbjl7uAMuimZeJPskJ7ai9uJJQM/tj3/77Njwa9mPdJHl1e0Xy5fnCF
 HWQrTsactlx7vf412Ohvxka15s5QokedRX3+y6O2MSskfeSQm4LAxaoeu9e4Vs15VzBgJQR6w9y
 qm0DsJ3b9MrxIragLOz8MKILE4p+L/CFdTnW51bVn6+Ruz3ql7Sl56cXCIr9yAwKJJV3lvht7lm
 TeQh2GI3pRVytczxb9
X-Received: by 2002:a17:90b:4cc4:b0:3bb:7615:16ad with SMTP id
 98e67ed59e1d1-3bbbb7c3c37mr6993501a91.38.1798096955424; Wed, 23 Dec 2026
 23:22:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: kittener White <xkittener@gmail.com>
Date: Thu, 24 Dec 2026 15:22:23 +0800
X-Gm-Features: Aa3M54rx16P6Sd98W6ToW1ysxmaZTER5aItp50f4OWArBEOXAWKjkqw8OzlfQbI
Message-ID: <CA+cu=Hnm8vJbUeEW+U1PzYzz4mV4VaWQ2Oen9OEG6=ZJnXVR7A@mail.gmail.com>
Subject: [BUG] drm/amdkfd: resume prefix reaches !peer_pdd warnings in
 map/unmap TLB flush loops
To: Felix Kuehling <Felix.Kuehling@amd.com>, amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: multipart/alternative; boundary="0000000000004cc1de06635c1235"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004cc1de06635c1235
Content-Type: text/plain; charset="UTF-8"

Reporter: Kaiyu Xie

Affected versions:
- Reproduced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.
- Source inspection of Linux v7.4 shows the same WARN_ON_ONCE(!peer_pdd)
post-sync lookups in both functions.
- v7.4 has not yet been runtime-tested with the reproducer.
- Hardware used for the 7.0.14 test: AMD Radeon AI PRO R9700, gfx1201.

Summary:
The map and unmap ioctls use args->n_success as the starting index for
their validation/mapping loops, but their post-sync TLB-flush loops restart
at index zero. With n_success == n_devices, the first loop is skipped while
the second loop processes a user-supplied device ID that was never
validated by the first loop.

An invalid ID in this resume prefix produces WARN_ON_ONCE(!peer_pdd) in
both:
- kfd_ioctl_map_memory_to_gpu()
- kfd_ioctl_unmap_memory_from_gpu()

These are two call sites of the same loop-bound/index-validation issue and
are therefore reported together.

Relevant control flow:
    for (i = args->n_success; i < args->n_devices; i++) {
        peer_pdd = kfd_process_device_data_by_id(p, devices_arr[i]);
        if (!peer_pdd)
            ... return error ...
        ...
    }

    ...

    for (i = 0; i < args->n_devices; i++) {
        peer_pdd = kfd_process_device_data_by_id(p, devices_arr[i]);
        if (WARN_ON_ONCE(!peer_pdd))
            continue;
        ...
    }

Observed traces on 7.0.14:
    WARNING: .../amdkfd/kfd_chardev.c:1361 at
kfd_ioctl_map_memory_to_gpu+0x9aa/0xc70 [amdgpu]

and:

    WARNING: .../amdkfd/kfd_chardev.c:1455 at
kfd_ioctl_unmap_memory_from_gpu+0x87e/0xaa0 [amdgpu]

Expected behavior:
Every device ID consumed by the post-sync loop should have passed the same
validation as IDs consumed by the initial loop, or the resume prefix should
be handled without treating an invalid userspace-supplied state as a kernel
invariant violation.

Actual behavior:
A user-controlled resume state allows an unvalidated ID to reach
WARN_ON_ONCE(!peer_pdd).

Impact:
The demonstrated impact is a kernel warning. Configurations with
panic_on_warn=1 can turn this into a denial of service. No memory
corruption or privilege escalation has been demonstrated.

Suggested fix direction:
Make validation and consumption use consistent index ranges, or explicitly
validate the resume prefix before entering the post-sync loop. Please also
cover both map and unmap with a regression test using n_success ==
n_devices and an invalid ID.

Reproducer:
Small fixed-parameter C reproducers for both call sites are available and
can be shared with maintainers on request. They are not included in this
public posting.

--0000000000004cc1de06635c1235
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Reporter: Kaiyu Xie<br><br>Affected versions:<br>- Reprodu=
ced on Linux 7.0.14-amd-kcov-kasan, based on mainline Linux 7.0.14.<br>- So=
urce inspection of Linux v7.4 shows the same WARN_ON_ONCE(!peer_pdd) post-s=
ync lookups in both functions.<br>- v7.4 has not yet been runtime-tested wi=
th the reproducer.<br>- Hardware used for the 7.0.14 test: AMD Radeon AI PR=
O R9700, gfx1201.<br><br>Summary:<br>The map and unmap ioctls use args-&gt;=
n_success as the starting index for their validation/mapping loops, but the=
ir post-sync TLB-flush loops restart at index zero. With n_success =3D=3D n=
_devices, the first loop is skipped while the second loop processes a user-=
supplied device ID that was never validated by the first loop.<br><br>An in=
valid ID in this resume prefix produces WARN_ON_ONCE(!peer_pdd) in both:<br=
>- kfd_ioctl_map_memory_to_gpu()<br>- kfd_ioctl_unmap_memory_from_gpu()<br>=
<br>These are two call sites of the same loop-bound/index-validation issue =
and are therefore reported together.<br><br>Relevant control flow:<br>=C2=
=A0 =C2=A0 for (i =3D args-&gt;n_success; i &lt; args-&gt;n_devices; i++) {=
<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 peer_pdd =3D kfd_process_device_data_by_id(=
p, devices_arr[i]);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!peer_pdd)<br>=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ... return error ...<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 ...<br>=C2=A0 =C2=A0 }<br><br>=C2=A0 =C2=A0 ...<br><br>=C2=A0=
 =C2=A0 for (i =3D 0; i &lt; args-&gt;n_devices; i++) {<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i])=
;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (WARN_ON_ONCE(!peer_pdd))<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 ..=
.<br>=C2=A0 =C2=A0 }<br><br>Observed traces on 7.0.14:<br>=C2=A0 =C2=A0 WAR=
NING: .../amdkfd/kfd_chardev.c:1361 at kfd_ioctl_map_memory_to_gpu+0x9aa/0x=
c70 [amdgpu]<br><br>and:<br><br>=C2=A0 =C2=A0 WARNING: .../amdkfd/kfd_chard=
ev.c:1455 at kfd_ioctl_unmap_memory_from_gpu+0x87e/0xaa0 [amdgpu]<br><br>Ex=
pected behavior:<br>Every device ID consumed by the post-sync loop should h=
ave passed the same validation as IDs consumed by the initial loop, or the =
resume prefix should be handled without treating an invalid userspace-suppl=
ied state as a kernel invariant violation.<br><br>Actual behavior:<br>A use=
r-controlled resume state allows an unvalidated ID to reach WARN_ON_ONCE(!p=
eer_pdd).<br><br>Impact:<br>The demonstrated impact is a kernel warning. Co=
nfigurations with panic_on_warn=3D1 can turn this into a denial of service.=
 No memory corruption or privilege escalation has been demonstrated.<br><br=
>Suggested fix direction:<br>Make validation and consumption use consistent=
 index ranges, or explicitly validate the resume prefix before entering the=
 post-sync loop. Please also cover both map and unmap with a regression tes=
t using n_success =3D=3D n_devices and an invalid ID.<br><br>Reproducer:<br=
>Small fixed-parameter C reproducers for both call sites are available and =
can be shared with maintainers on request. They are not included in this pu=
blic posting.<br></div>

--0000000000004cc1de06635c1235--
