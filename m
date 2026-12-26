Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F1606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 17:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRs6o3Nw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7DF2F10EA39;
	Sun, 27 Dec 2026 17:19:52 +0000 (UTC)
Received: from mail-dl2-f6.google.com (mail-dl2-f6.google.com [74.125.229.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF1DE10E631
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 17:45:16 +0000 (UTC)
Received: by mail-dl2-f6.google.com with SMTP id
 a92af1059eb24-1cfa04e6ffbso351476c88.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 09:45:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798307116; cv=none;
 d=google.com; s=arc-20260327;
 b=NWqUXDyvxhCkgcEyZZmIqKujUvFbYljbahpvIfbAUoeth+JOUEv/4uUzkOVRlHtPZ0
 l0WzBjIduhgdVis/jgg9YyOq+qOBQgjO2CGLr1FrgnpNthjHMl69dq9GS4itTFYjIuj6
 YvXOBVxY9XvP1EK5GixP2UchedX/u4gGW5jplF212IirUMH9kifm0qHg/ZhRTElsh6LR
 3WMzySqRWZGDHalwgjB37G7xsOCnBh7amsSzq3pt04945A4SZRDBTCA9tc0SuiIzFibJ
 6QUKWm8+XZMzrR347UTG3mZFGSuW+N5OI9bMeYpITc2Jtq20Y2Aitw8OBp+mcYuTNFAn
 I5UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=kprc8H5Hh6H17qYr7LA0yxnYuMAWIJNdEtXdpZjoXno=;
 fh=3dZimftwZUsjpujyQeS3Ud8Ddz1IivNzLT+9LW7ykZM=;
 b=KsUHnKhAgEon8S7OuBr+hXCIrHS1xiyaPOjZ/8jDSU+qRx7tGaZVP3+FDeY8ghutWQ
 ExR3yrMV8+zKZy1vr5HszRN3th4/CijnVxxsvC1swsFpFRdB+5CZIQ/0r305LosgrFnS
 Ur1/DvbGXcH7wtYnrg0qPrBklC0kUZXWMmeTTB5g1tOf9GvFp9qexa0QNzDZSydQwYO7
 x9jav8P18VddLCDxwge90jaWPe99VdwR3xjBJGwCW3clFmA03dAOI/6AF9/pmz5Xyif0
 Nsm90nNOD0rAOuE2g0NSGYO56fzlHGFL9u4nxd0pMwM7gDodl5QajgZ2MFL6Brfz4odo
 pmJQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798307116; x=1798911916; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kprc8H5Hh6H17qYr7LA0yxnYuMAWIJNdEtXdpZjoXno=;
 b=IRs6o3NwuC05ImTzcnZ7Mqg4VU/Lk+8hqOpilhfM+PFZmcgqE4TieVu/vUKbpLw/kQ
 ZHBNVq3Syg71fcVUu+9doWw/Hm5JSfwRYkWMeDRPbHENkKgrfVqoL7RpG87ipwib59E7
 g2/Pv1pT7iRt9OM0CY5tfkOCBq5+eZVYeKIvk28fEnPPONsivu4V8cg965NDtb2DaR9S
 7F1x+0ODBiaBIXZ6LGqntU2VOOCaI1cRZXCdS/eUGg2ajZ7D3eKpxhgyHqtKTRgCqeaX
 3Cgj0p2OMUjpRwfT9TRFF1/+jnX3R3v5OiWuvyIZNUWaoydovmflL0e0SSxAVrc2CxSA
 apLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798307116; x=1798911916;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=kprc8H5Hh6H17qYr7LA0yxnYuMAWIJNdEtXdpZjoXno=;
 b=dQ2EDEIHjD1+MG6ncS4d9g6pmj6bNJIXCQUlkk+XAo5ehRiLpM4L0N6nwsok3DBv6o
 WJWIRKr93r3uAFFHAf5sY0WiqR02jhoH1QYuLeQgwd49wISkzOFepkruz/YhGgvh06kW
 2KUewjognmPpn3QyOVfEtoHuQhY+wGjn4bfY54WQ7VhbZ3fHnf1MEExbdgZrMb30WwJL
 b6U+WHQ8n0DX/cfyX95JJXxeouNeeq9KHeLV8r2fw9U8FIaxs+UWSYoYRkMRAsGzmKIz
 Z245yrvITuRCKWIH6EcZ/zn5xuTVuuNj27wj5VBCdzD8mhWxJGK2hlpwcXvfx5IPL3lR
 krKg==
X-Forwarded-Encrypted: i=1;
 AL+hErErbGXb9kug5uHMam3u0tkTisvxIo510NBUwAPsufRYw0XUO2/kw08tqYS8WFc07jdejTEwSzeco48=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFvvBqqyqVYMLqEBDMXlf4S9ASrqCUfspWybV3iiMKN3U/MMfVC
 pKMykbi8XmmXhKk2BRq9/+o0tzb362MeHMQb1cwZD3+8SFeftVEXygygkkzoWrC1KSblbL72Tlo
 E4iFaBFcCMhrcccZSMfVBZgfkgSrc7CQ=
X-Gm-Gg: AZFdTZdAVs3EETNpOkYwBnQodSZxBeLy5Upv9dZBFjuYQHVuMHfN/rA6ouFFNzQBEwm
 Ym/b6h33Aq7NpGPzCjSpj7bcOpqWJa83GoDdB3jbCYIXRG2TSsFGAGn0AzVWBJYd7hMQsju2SYQ
 lFvjnCrQB3Xfseyxg8AbY0e91S5Xjd9fEVHaYwOOdSfHcVP/OfWcfMpokqqatoL9YfVxIwd7G6l
 Dxb8Z1A9+wTP5j8kde9RWSfFH66FGCIrmyHnvUCvNGIdMqBSblv8czWvTOuPLMzFunEuVAx+l89
 VD2YbLmnx08aRCWdFv8OusJx1/4B1lMt8C7IGhjKBgB3Q3Ajt7Cz1B+nAvqcFiI0Xqnb52zhJBR
 j5bI7+rqqV0XCijjxDQnlN/isgh1PXEGgj33FP0bMZTExyhttXGhpRXMdsKm3tZA7kAo0lE5u2G
 93GxvbSM1pFy3D
X-Received: by 2002:a05:7023:e4b:10b0:1b6:2faf:17bc with SMTP id
 a92af1059eb24-1c9b6883ca8mr13853649c88.15.1798307115778; Sat, 26 Dec 2026
 09:45:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: James Smith <james.smith30255@gmail.com>
Date: Sat, 26 Dec 2026 11:45:04 -0600
X-Gm-Features: Aa3M54qEWzrbuDcqG6g_jN-cr9L0sXoQorDZrOw6lA4dZJyTwUD73DCbxhgCm00
Message-ID: <CAC3csn3OjfEpis6QZMWrx0wGQ4PiQK58cJLSgNoKpbZbXnBq1Q@mail.gmail.com>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
To: "jhubbard@nvidia.com" <jhubbard@nvidia.com>
Cc: "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>, 
 "alex@shazbot.org" <alex@shazbot.org>,
 "aliceryhl@google.com" <aliceryhl@google.com>, 
 "arthur@vgpu.io" <arthur@vgpu.io>, "bhelgaas@google.com" <bhelgaas@google.com>,
 "dakr@kernel.org" <dakr@kernel.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "github@silasmueller.de" <github@silasmueller.de>,
 "jgg@nvidia.com" <jgg@nvidia.com>, 
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, 
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, 
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>, 
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>, 
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>, 
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "zhiw@nvidia.com" <zhiw@nvidia.com>
Content-Type: multipart/alternative; boundary="000000000000d5454906638d00e3"
X-Mailman-Approved-At: Sun, 27 Dec 2026 17:19:51 +0000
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

--000000000000d5454906638d00e3
Content-Type: text/plain; charset="UTF-8"

> thanks,
> --
> John Hubbard

... jhubbard@nvidia.com

Not sure another NVDA developer really has the standing to deny a claim of
NVDA conflict of interest...

> harassing this project
> your AI-powered hobby
> merge the resulting dumpster fire

A RFC is harassment? On what basis is it a dumpster fire? Hard to combat
conflict of interest claims when all you have is name calling.


thanks,
--
James Smith

--000000000000d5454906638d00e3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

&gt;=C2=A0<span style=3D"font-family:monospace;font-size:inherit;white-spac=
e:pre-wrap;color:rgb(0,0,51)">thanks,</span><div dir=3D"auto"><span style=
=3D"font-family:monospace;font-size:inherit;white-space:pre-wrap;color:rgb(=
0,0,51)">&gt; --=C2=A0</span></div><div dir=3D"auto"><span style=3D"font-fa=
mily:monospace;font-size:inherit;white-space:pre-wrap;color:rgb(0,0,51)">&g=
t; John Hubbard</span></div><div dir=3D"auto"><span style=3D"font-family:mo=
nospace;font-size:inherit;white-space:pre-wrap;color:rgb(0,0,51)"><div styl=
e=3D"font-size:inherit;font-family:monospace" dir=3D"auto"><br></div><div s=
tyle=3D"font-size:inherit;font-family:monospace" dir=3D"auto">... <a href=
=3D"mailto:jhubbard@nvidia.com">jhubbard@nvidia.com</a></div><br></span></d=
iv><div dir=3D"auto"><span style=3D"font-family:monospace;font-size:inherit=
;white-space:pre-wrap;color:rgb(0,0,51)">Not sure another NVDA developer re=
ally has the standing to deny a claim of NVDA conflict of interest... </spa=
n></div><div dir=3D"auto"><span style=3D"font-family:monospace;font-size:in=
herit;white-space:pre-wrap;color:rgb(0,0,51)"><br></span></div><div dir=3D"=
auto"><span style=3D"font-family:monospace;font-size:inherit;white-space:pr=
e-wrap;color:rgb(0,0,51)">&gt; </span><span style=3D"font-family:monospace;=
font-size:inherit;white-space:pre-wrap;color:rgb(0,0,51)">harassing this pr=
oject</span></div><div dir=3D"auto"><span style=3D"font-family:monospace;fo=
nt-size:inherit;white-space:pre-wrap;color:rgb(0,0,51)">&gt; </span><span s=
tyle=3D"font-family:monospace;font-size:inherit;white-space:pre-wrap;color:=
rgb(0,0,51)">your AI-powered hobby</span></div><div dir=3D"auto">&gt;<span =
style=3D"font-family:monospace;font-size:inherit;white-space:pre-wrap;color=
:rgb(0,0,51)"> merge the resulting dumpster fire</span></div><div dir=3D"au=
to"><span style=3D"font-family:monospace;font-size:inherit;white-space:pre-=
wrap;color:rgb(0,0,51)"><br></span></div><div dir=3D"auto"><span style=3D"f=
ont-family:monospace;font-size:inherit;white-space:pre-wrap;color:rgb(0,0,5=
1)">A RFC is harassment? On what basis is it a dumpster fire? Hard to comba=
t conflict of interest claims when all you have is name calling.</span></di=
v><div dir=3D"auto"><span style=3D"font-family:monospace;font-size:inherit;=
white-space:pre-wrap;color:rgb(0,0,51)"><br></span></div><div dir=3D"auto">=
<span style=3D"font-family:monospace;font-size:inherit;white-space:pre-wrap=
;color:rgb(0,0,51)"><br></span></div><div dir=3D"auto">thanks,</div><div di=
r=3D"auto">--</div><div dir=3D"auto"><span style=3D"font-family:monospace;f=
ont-size:inherit;white-space:pre-wrap;color:rgb(0,0,51)">James Smith</span>=
</div>

--000000000000d5454906638d00e3--
