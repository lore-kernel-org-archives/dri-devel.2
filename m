Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E4F606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQUpp5ur
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E231610F1B2;
	Mon, 30 Nov 2026 15:17:21 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74CFE10E154
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 17:59:20 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so5881267a91.1
 for <dri-devel@lists.freedesktop.org>; Sat, 28 Nov 2026 09:59:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795888760; cv=none;
 d=google.com; s=arc-20260327;
 b=ZAzj031s7VMYw3AdCi0bR3JHuRr1MYbynioxZXM8HwYawOB8TCnKC411t6F1NVmjBp
 zI778FYPhCE+Tk+HJ2sTD5sMwLA+Zdyly89SgC7BaFXBQQ0qV6oMNkrbMYltzyiIpuJ7
 I2FsUUvSyrupoqWjU8b+9Mkg07jncW3SdTAC5vSS/FVYpEI4IGmPHPjYybKx5iOHQ4TH
 B7VyNW52WSDu9xxl+NZgRMqG7DgQqy/CpD236A51X33sBCiOiSCgKOgdNYg94QJn2hiB
 QCvR2BZbbanwu4Bb/eW9LfAfEIHECoIerJYsB9Ld/7dMA2x6rPxjITjw5BcnnKFPTfeq
 +XIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
 fh=pJS9BMdWSJ8tJAtOQHpvjwsWeQcv1/031f/SFDfXhdA=;
 b=dI8qPE+tSBaGgUICyzk8URdXJ+3UAqN5DM1mEL0xvxSSCaYmg7Hqkovak41eKmHVl6
 lFdu0LCPEcPjz9lL4ogS0EZ7daJW+wVnceQ+E8ye+24s36UgHA1Wv/1xaisEgEqOq/ln
 8lkbuiWCTdgEJAnbSn+eRCajAjTdr7p379CGDm3SteQbB8P7waq5ftrFjwerJm2WXcNT
 hzL3GvaG1Jq2fWM+DyHqYG7zIdIn+Ct2vH3w32YIKQIMa3dfsamo96h27eLrfDBjNkwr
 dvYhG3PUj1U53TL6Xlu3JyKG2bDQtEOZTDC+jfTSK1JhYerG6P+grhpXXqjFjZG3UITG
 SexQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795888760; x=1796493560; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
 b=ZQUpp5ur8xKO1/Qrbsr6URaNBqx3TTf9FTBqX8Y5Nqxz+wwnKDVZGJeAF/N5ViOhFq
 6V15hZPZYciY60yg022lh5YBsGtCVKci5iY4/ewy2gCfqLTjiDpaFA0BmpW62wxZqQXv
 yUEQeW2cEdZINDEm2izcWCQl2iH55Tw/pt0h1Y3ZRXtXIfrfR8WM6jptYgVHGdF71mg5
 VhBY9484vQhn1DpGXEDxRqtT4W7WTOW1H51/wgkS+8LzZxyZaGi4IbdGM9YFq6yDKCKK
 HNOzYPzmbSxKBsatAHocxenIC5j6Anq03djVIC8tLQU2lmcBG+Uei+l63QOLVjLFczU/
 Pd3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795888760; x=1796493560;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xPGD8CGOsMh/jTIOkvJhUCYfTJKM2SQTeM8NEfdaiiA=;
 b=x6LfzOEdjBcMbnwhR/63wJXogcMe67DermdGa/YktGceUHJ1sfydHnYZL72B+kHrnp
 K1ickeVVRsYiK2nL0KGjbAg/tsoiAP8c3Lzlylpyl44w1fenUgmfwTrZvlT37502n/PH
 HyO0+TieDTaHrXtk9/mevohJpC/pdEYMdYIPIyJlXigWFIRMl8ZL9dLCjdjWGHYoCslA
 FlAWZKmz/uVBwr0NVI3UhZJuQ/YXapySKpfF0w4VSxDRutD9IAwf4SuXjjyHNWPwoKNL
 91vHJc+Q0w1sH7+ygBIkseZkMupJBr79C/a3K5IgsSKTE2n3VfaW4JE1bDxP07TZoo1G
 XiJQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFWbMk2jPjLTQTFuDUUYYmglbvhNQKd9Wci4jdyIItU5UxLgw2X3nX+J4+GEWdNIBqMW5l7rUGiyqA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z86nMgyNbu6uRtsGztRKSg3OZv+KFO94ysVOoCDHz3BBCEd+euA
 v/FbvEX8VgH7/ZoLtDwja4ahmKhlFdz3Cx4qrDllpXrU5pl+CmB2rnyGEwTahOk4QvwZa921e0J
 OqeXW5RBjSpCV5S63WrOylmWprYGvuQ==
X-Gm-Gg: AZFdTZdbJfaXm/gqxhEf4KFDXhYjyYcXdH8nTWBQGVI3h3YddIyU00nAiGeZd1scddL
 UufviGNCiqZtaJhlzT//F5zYekTDpWnRKJSix7iy2zTlHVivnNT6F2EMfx1QDPJP3XxvdbXE1+4
 Hrlv/R9gwSbZ4UZbDvqfKnSngyARFbRgUR5EIw/RpVIJgBN1/ntvIlrhKjrjL7DuoYanrVtTuHL
 /CM4Zyr0bCM6uvZoibi5Cc9CaCP/0vEtukRSchnwHTlu/NM+8wW9dcKIBeihtDVH2SiUYexC2dn
 ycXNLCEPBIlT7NyBSm5FE7fMIvfl7s/tW582uJW/VV16c3LejYyUKEgNz49qz+8UjsuHcyeEJ6S
 PmO/5GmAyMrpWVigMV2BGRtnsdr0Z8e3U2ig=
X-Received: by 2002:a17:90b:3c06:b0:3b3:c9d1:9b65 with SMTP id
 98e67ed59e1d1-3b41c94d32emr28188985a91.51.1795888759940; Sat, 28 Nov 2026
 09:59:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: =?UTF-8?Q?Niccol=C3=B2_Viale?= <xnklp0x@gmail.com>
Date: Sat, 28 Nov 2026 18:59:07 +0100
X-Gm-Features: Aa3M54qJVTcDgWIQxJMGwmOIQJtJBg_6XYzE6WLyXoStYG4vW4IrqRpp_4kSWOI
Message-ID: <CAO7JX3mskTrStdbiLGAoCAfvTEYiuGF-1_nFvvGhZ4WyG8nHyA@mail.gmail.com>
Subject: [REGRESSION] 6.12.118: nouveau skips devinit on GM108 (MX110) and
 hangs the boot since "drm/nouveau/devinit/gf100-: try to avoid double-running
 vbios scripts"
To: lyude@redhat.com, dakr@kernel.org
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 stable@vger.kernel.org, regressions@lists.linux.dev, 
 Sasha Levin <sashal@kernel.org>, Dave Airlie <airlied@redhat.com>
Content-Type: multipart/alternative; boundary="00000000000097ad1d066159ef64"
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=1.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000097ad1d066159ef64
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 DISCLOSURE: this report is AI-written and the investigation was done with
the help of AI, I understand some aspects of this but I'm not an expert in
the field, I only have a CS degree. Sorry if this comes out as slop, I'm
trying to help.

Hi,

after a Debian 13 (LMDE 7) laptop updated from kernel 6.12.117 to
6.12.118, it no longer boots: black screen, recovery mode included.
Booting with modprobe.blacklist=3Dnouveau works, and 6.12.117 works.

Hardware:
- Lenovo laptop (PCI subsystem 3f19)
- Intel UHD 620 (WhiskeyLake-U, i915), which drives the panel
- NVIDIA GeForce MX110 at 01:00.0, PCI class "3D controller"
  (no outputs, no legacy VGA)
- nouveau: NVIDIA GM108 (1180e0a2), VBIOS 82.08.77.00.c0, 2048 MiB GDDR5

Kernels (Debian builds of upstream stable):
- good: 6.12.117+deb13-amd64
- bad:  6.12.118+deb13-amd64
- v6.12.119 has the same devinit code (not tested)

Suspected commit:
  3bc8829ce429 ("drm/nouveau/devinit/gf100-: try to avoid double-running
vbios scripts")
  upstream commit 2139cb633d48ebbbaec88d2e5a8ebe8e774df4fb

Reproduction on 6.12.118, booted with nouveau blacklisted, then
loading nouveau by hand:

1) sudo modprobe nouveau modeset=3D1 runpm=3D0 config=3DNvForcePost=3D1
debug=3Ddevinit=3Ddebug
   Loads fine:

    nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)
    nouveau 0000:01:00.0: bios: version 82.08.77.00.c0
    nouveau 0000:01:00.0: devinit: running init tables
    nouveau 0000:01:00.0: fb: 2048 MiB GDDR5
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [
PRIVRING ]
    nouveau 0000:01:00.0: drm: VRAM: 2048 MiB
    [drm] Initialized nouveau 1.4.0 for 0000:01:00.0 on minor 1
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444 [
PRIVRING ]

2) After a reboot:
   sudo modprobe nouveau modeset=3D1 runpm=3D0 debug=3Ddevinit=3Ddebug
   No "running init tables", then the whole machine freezes:

    nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)
    nouveau 0000:01:00.0: bios: version 82.08.77.00.c0
    nouveau 0000:01:00.0: fb: -1159778304 MiB GDDR5
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 10f65c [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17e280 [
PRIVRING ]
    nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17e338 [
PRIVRING ]

   (-1159778304 MiB is 0xbadf3000 as a 32-bit value.)

On 6.12.117 and older kernels, "MMIO read of 00000000 FAULT at 6013d4
[ PRIVRING ]" was already logged regularly, so the VGA CRTC registers
(PRMCIO, e.g. the read in nvkm_lockvgac()) are not accessible on this
GPU.

Analysis (from reading the code, please double-check):
- The GPU is not POSTed at boot, so gf100_devinit_preinit() finds bit 1
  of 0x2240c clear and sets post =3D true.
- The new fallback then reads VGA CRTC 0x00 and 0x1a through
  nvkm_rdvgac(). On this headless GPU those accesses fault (0x6013d4)
  and return a non-zero error value, so the code concludes the VBIOS
  has already run and sets post =3D false.
- The VBIOS init tables are therefore skipped, the memory controller
  is left uninitialized (the VRAM size reads back as 0xbadf3000), and
  the machine hangs.
- In the 6.12.y backport, the "only works if there's a display engine"
  guard is dead code: it tests the return value of
  nvkm_devinit_disable(), which always returns 0 in this tree. Mainline
  uses "if (device->disp)" instead. That probably would not save this
  machine either: the display engine does not seem to be disabled here
  (with NvForcePost, nouveau accessed PDISP and faulted at 0x619444),
  so mainline is very likely affected too. I have not tested mainline.

Possible directions: revert the commit from 6.12.y (and possibly
mainline), or only trust the VGA CRTC check when the GPU actually
decodes legacy VGA (VGA-class PCI device) and the reads do not fault.

Workarounds: blacklisting nouveau, or nouveau.config=3DNvForcePost=3D1.
NvForcePost only covers the first init; we also used runpm=3D0 because
the same decision is presumably made again on runtime resume.

I'm happy to test patches.

#regzbot introduced: 3bc8829ce429

Thanks,
Niccol=C3=B2

--00000000000097ad1d066159ef64
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>
DISCLOSURE: this report=C2=A0is AI-written and the investigation was done w=
ith the help of AI, I understand some aspects of this but I&#39;m not an ex=
pert in the field, I only have a CS degree. Sorry if this comes out as slop=
, I&#39;m trying to help.

<br><br>Hi,<br><br>after a Debian 13 (LMDE 7) laptop updated from kernel 6.=
12.117 to<br>6.12.118, it no longer boots: black screen, recovery mode incl=
uded.<br>Booting with modprobe.blacklist=3Dnouveau works, and 6.12.117 work=
s.</div><div><br>Hardware:<br>- Lenovo laptop (PCI subsystem 3f19)<br>- Int=
el UHD 620 (WhiskeyLake-U, i915), which drives the panel<br>- NVIDIA GeForc=
e MX110 at 01:00.0, PCI class &quot;3D controller&quot;<br>=C2=A0 (no outpu=
ts, no legacy VGA)<br>- nouveau: NVIDIA GM108 (1180e0a2), VBIOS 82.08.77.00=
.c0, 2048 MiB GDDR5<br><br>Kernels (Debian builds of upstream stable):<br>-=
 good: 6.12.117+deb13-amd64<br>- bad: =C2=A06.12.118+deb13-amd64<br>- v6.12=
.119 has the same devinit code (not tested)<br><br>Suspected commit:<br>=C2=
=A0 3bc8829ce429 (&quot;drm/nouveau/devinit/gf100-: try to avoid double-run=
ning vbios scripts&quot;)<br>=C2=A0 upstream commit 2139cb633d48ebbbaec88d2=
e5a8ebe8e774df4fb<br><br>Reproduction on 6.12.118, booted with nouveau blac=
klisted, then<br>loading nouveau by hand:<br><br>1) sudo modprobe nouveau m=
odeset=3D1 runpm=3D0 config=3DNvForcePost=3D1 debug=3Ddevinit=3Ddebug<br>=
=C2=A0 =C2=A0Loads fine:<br><br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: NVIDIA =
GM108 (1180e0a2)<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bios: version 82.08=
.77.00.c0<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: devinit: running init tabl=
es<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: fb: 2048 MiB GDDR5<br>=C2=A0 =C2=
=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 6013d4 [ PRIV=
RING ]<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: drm: VRAM: 2048 MiB<br>=C2=A0=
 =C2=A0 [drm] Initialized nouveau 1.4.0 for 0000:01:00.0 on minor 1<br>=C2=
=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 619444=
 [ PRIVRING ]<br><br>2) After a reboot:<br>=C2=A0 =C2=A0sudo modprobe nouve=
au modeset=3D1 runpm=3D0 debug=3Ddevinit=3Ddebug<br>=C2=A0 =C2=A0No &quot;r=
unning init tables&quot;, then the whole machine freezes:<br><br>=C2=A0 =C2=
=A0 nouveau 0000:01:00.0: NVIDIA GM108 (1180e0a2)<br>=C2=A0 =C2=A0 nouveau =
0000:01:00.0: bios: version 82.08.77.00.c0<br>=C2=A0 =C2=A0 nouveau 0000:01=
:00.0: fb: -1159778304 MiB GDDR5<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus=
: MMIO read of 00000000 FAULT at 6013d4 [ PRIVRING ]<br>=C2=A0 =C2=A0 nouve=
au 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 10f65c [ PRIVRING ]<br=
>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of 00000000 FAULT at 17=
e280 [ PRIVRING ]<br>=C2=A0 =C2=A0 nouveau 0000:01:00.0: bus: MMIO read of =
00000000 FAULT at 17e338 [ PRIVRING ]<br><br>=C2=A0 =C2=A0(-1159778304 MiB =
is 0xbadf3000 as a 32-bit value.)<br><br>On 6.12.117 and older kernels, &qu=
ot;MMIO read of 00000000 FAULT at 6013d4<br>[ PRIVRING ]&quot; was already =
logged regularly, so the VGA CRTC registers<br>(PRMCIO, e.g. the read in nv=
km_lockvgac()) are not accessible on this<br>GPU.<br><br>Analysis (from rea=
ding the code, please double-check):<br>- The GPU is not POSTed at boot, so=
 gf100_devinit_preinit() finds bit 1<br>=C2=A0 of 0x2240c clear and sets po=
st =3D true.<br>- The new fallback then reads VGA CRTC 0x00 and 0x1a throug=
h<br>=C2=A0 nvkm_rdvgac(). On this headless GPU those accesses fault (0x601=
3d4)<br>=C2=A0 and return a non-zero error value, so the code concludes the=
 VBIOS<br>=C2=A0 has already run and sets post =3D false.<br>- The VBIOS in=
it tables are therefore skipped, the memory controller<br>=C2=A0 is left un=
initialized (the VRAM size reads back as 0xbadf3000), and<br>=C2=A0 the mac=
hine hangs.<br>- In the 6.12.y backport, the &quot;only works if there&#39;=
s a display engine&quot;<br>=C2=A0 guard is dead code: it tests the return =
value of<br>=C2=A0 nvkm_devinit_disable(), which always returns 0 in this t=
ree. Mainline<br>=C2=A0 uses &quot;if (device-&gt;disp)&quot; instead. That=
 probably would not save this<br>=C2=A0 machine either: the display engine =
does not seem to be disabled here<br>=C2=A0 (with NvForcePost, nouveau acce=
ssed PDISP and faulted at 0x619444),<br>=C2=A0 so mainline is very likely a=
ffected too. I have not tested mainline.<br><br>Possible directions: revert=
 the commit from 6.12.y (and possibly<br>mainline), or only trust the VGA C=
RTC check when the GPU actually<br>decodes legacy VGA (VGA-class PCI device=
) and the reads do not fault.<br><br>Workarounds: blacklisting nouveau, or =
nouveau.config=3DNvForcePost=3D1.<br>NvForcePost only covers the first init=
; we also used runpm=3D0 because<br>the same decision is presumably made ag=
ain on runtime resume.<br><br>I&#39;m happy to test patches.<br><br>#regzbo=
t introduced: 3bc8829ce429<br><br>Thanks,</div><div>Niccol=C3=B2</div></div=
>

--00000000000097ad1d066159ef64--
