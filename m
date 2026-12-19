Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F23606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=C2oiuEP1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 36E7910E775;
	Sun, 20 Dec 2026 11:04:36 +0000 (UTC)
Received: from mail-244104.protonmail.ch (mail-244104.protonmail.ch
 [109.224.244.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4C3C10E561
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1797686908; x=1797946108;
 bh=vO+o6cvTqZbC9gqCWyuvR5nAWJ5jDVDHOn7E8uAmQWA=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=C2oiuEP1SPhJSII+1dtMzGNFUJuXHoVtw8rNaPr81LoxqMOlpbzfI5So2lpex2UfQ
 Vrc+tyXAzKfpBDs2FKg+n3lNyYxOX6WMEkuAJ6/HbeRaMqsYe5lL7aypEDkGIotbkm
 IdXmpowXHrYELUShyiEtiElW2Rv2zI3rhfwHaMaYH5URn9Udoeui3STUCDnI52LrhB
 NtXzzD1Z28BpimrpbSVFbG1TPwWfey/L9KgLpq5QMvHMD2SUgr1Mj4S85mGFRz9r/F
 JV10kYFMaTqGWBtu2fFk2tO+BH7fvBoSP0lBzeyRc08gehXMfs4mY1X+SD1LgTeQpD
 KBxS8eAf9tCPg==
Date: Sat, 19 Dec 2026 13:28:22 +0000
To: "dakr@kernel.org" <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
 "acourbot@nvidia.com" <acourbot@nvidia.com>,
 "airlied@redhat.com" <airlied@redhat.com>,
 "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>,
 "aliceryhl@google.com" <aliceryhl@google.com>,
 "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>,
 "bhelgaas@google.com" <bhelgaas@google.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
 "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <CQUsLSVcwLGZqiFFVwVDCq6LxNfq6GlaBioYxqpfg2kRDHpNXUhhhEZzsyGOCNwu0TsKhmO7h6ds5pnJawIBBiwffX8IFsL9ALRDKik3ZBU=@vgpu.io>
In-Reply-To: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 9ae0b074563ffa01038c4befe9c459f0171b3d26
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha256;
 boundary="------9b409da33b845677d275eb54f49c991e8853bcf015dfcb1780d3fb510242a4fd";
 charset=utf-8
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------9b409da33b845677d275eb54f49c991e8853bcf015dfcb1780d3fb510242a4fd
Content-Type: multipart/mixed;boundary=cd3fcd633cc63f0af0c1be69ce7e827e94e05e04

--cd3fcd633cc63f0af0c1be69ce7e827e94e05e04
Content-Type: multipart/alternative;boundary=19075e2b40bbd2e2c62b45b095b1d47d8cb800a5

--19075e2b40bbd2e2c62b45b095b1d47d8cb800a5
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

&gt; The Nova driver project provides the designated upstream solution for
&gt; the hardware and features described above.


Hi Danilo,


Nova's vGPU path (Zhi's vGPU manager and VFIO variant driver on
nova-core) is SR-IOV based, so it only covers NVIDIA's vGPU-capable
parts. vgsp targets the GPUs it does not: GeForce and other non-SR-IOV
parts, running unmodified stock guest drivers.


Is mediated sharing of non-SR-IOV GPUs planned for Nova? If so, please
point me to it and I'll align with it rather than duplicate it.


If the answer is that this should be built on nova-core, I'm open to
discussing what that would take.


Thanks,
Arthur


  =

On Sat, Dec 19, 2026 at 7:26 AM, Danilo Krummrich &lt;dakr@kernel.org&gt; w=
rote:  On Sat Dec 19, 2026 at 9:27 AM CET, Arthur Rasmusson wrote:

&gt; I am writing to gather early architectural feedback before preparing a=


&gt; patch series to upstream vgsp, a GPL-2.0 pure-C VFIO mediated device

&gt; (mdev) host driver (proposed at drivers/vfio/pci/vgsp/) for GSP-capabl=
e

&gt; NVIDIA GPUs (Turing TU10x and newer).



The Nova driver project provides the designated upstream solution for the

hardware and features described above.



As a general rule, the kernel does not accept duplicate efforts upstream [1=
].



Thanks,

Danilo



[1] https://docs.kernel.org/process/3.Early-stage.html#early-discussion

--19075e2b40bbd2e2c62b45b095b1d47d8cb800a5
Content-Type: multipart/related;boundary=08df6e3ba7faf3b8dc4da0281b77d4f0f12fb1ad

--08df6e3ba7faf3b8dc4da0281b77d4f0f12fb1ad
Content-Type: text/html;charset=utf-8
Content-Transfer-Encoding: base64

PGh0bWw+PGhlYWQ+PC9oZWFkPjxib2R5PiAgIDxkaXYgZGlyPSJhdXRvIj48cCBz
dHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBweDsgOyAtd2Via2l0
LXRleHQtc3Ryb2tlOiAjMDAwMDAwIiBkaXI9ImF1dG8iPjxicj48L3A+CjxwIHN0
eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQt
dGV4dC1zdHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0
OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyAiPiZndDsgVGhlIE5vdmEg
ZHJpdmVyIHByb2plY3QgcHJvdmlkZXMgdGhlIGRlc2lnbmF0ZWQgdXBzdHJlYW0g
c29sdXRpb24gZm9yPC9zcGFuPjwvcD4KPHAgc3R5bGU9Im1hcmdpbjogMC4wcHgg
MC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0cm9rZTogIzAwMDAw
MCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHls
ZTogbm9ybWFsOyA7ICI+Jmd0OyB0aGUgaGFyZHdhcmUgYW5kIGZlYXR1cmVzIGRl
c2NyaWJlZCBhYm92ZS48L3NwYW4+PC9wPgo8cCBzdHlsZT0ibWFyZ2luOiAwLjBw
eCAwLjBweCAwLjBweCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAw
MDAwOyBtaW4taGVpZ2h0OiAxMy4wcHgiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2Vp
Z2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyAiPjwvc3Bhbj48YnI+
PC9wPgo8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBweDsg
OyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBzdHlsZT0iOyBm
b250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsgIj5IaSBE
YW5pbG8sPC9zcGFuPjwvcD4KPHAgc3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHgg
MC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0cm9rZTogIzAwMDAwMDsgbWlu
LWhlaWdodDogMTMuMHB4Ij48c3BhbiBzdHlsZT0iOyBmb250LXdlaWdodDogbm9y
bWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsgIj48L3NwYW4+PGJyPjwvcD4KPHAg
c3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtp
dC10ZXh0LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWln
aHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7ICI+Tm92YSdzIHZHUFUg
cGF0aCAoWmhpJ3MgdkdQVSBtYW5hZ2VyIGFuZCBWRklPIHZhcmlhbnQgZHJpdmVy
IG9uPC9zcGFuPjwvcD4KPHAgc3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4w
cHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4g
c3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFs
OyA7ICI+bm92YS1jb3JlKSBpcyBTUi1JT1YgYmFzZWQsIHNvIGl0IG9ubHkgY292
ZXJzIE5WSURJQSdzIHZHUFUtY2FwYWJsZTwvc3Bhbj48L3A+CjxwIHN0eWxlPSJt
YXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1z
dHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3Jt
YWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyAiPnBhcnRzLiB2Z3NwIHRhcmdldHMg
dGhlIEdQVXMgaXQgZG9lcyBub3Q6IEdlRm9yY2UgYW5kIG90aGVyIG5vbi1TUi1J
T1Y8L3NwYW4+PC9wPgo8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBw
eCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBz
dHlsZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7
IDsgIj5wYXJ0cywgcnVubmluZyB1bm1vZGlmaWVkIHN0b2NrIGd1ZXN0IGRyaXZl
cnMuPC9zcGFuPjwvcD4KPHAgc3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4w
cHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0cm9rZTogIzAwMDAwMDsgbWluLWhl
aWdodDogMTMuMHB4Ij48c3BhbiBzdHlsZT0iOyBmb250LXdlaWdodDogbm9ybWFs
OyBmb250LXN0eWxlOiBub3JtYWw7IDsgIj48L3NwYW4+PGJyPjwvcD4KPHAgc3R5
bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10
ZXh0LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6
IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7ICI+SXMgbWVkaWF0ZWQgc2hh
cmluZyBvZiBub24tU1ItSU9WIEdQVXMgcGxhbm5lZCBmb3IgTm92YT8gSWYgc28s
IHBsZWFzZTwvc3Bhbj48L3A+CjxwIHN0eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4
IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1zdHJva2U6ICMwMDAwMDAiPjxz
cGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5v
cm1hbDsgOyAiPnBvaW50IG1lIHRvIGl0IGFuZCBJJ2xsIGFsaWduIHdpdGggaXQg
cmF0aGVyIHRoYW4gZHVwbGljYXRlIGl0Ljwvc3Bhbj48L3A+CjxwIHN0eWxlPSJt
YXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1z
dHJva2U6ICMwMDAwMDA7IG1pbi1oZWlnaHQ6IDEzLjBweCI+PHNwYW4gc3R5bGU9
IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7ICI+
PC9zcGFuPjxicj48L3A+CjxwIHN0eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAu
MHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1zdHJva2U6ICMwMDAwMDAiPjxzcGFu
IHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1h
bDsgOyAiPklmIHRoZSBhbnN3ZXIgaXMgdGhhdCB0aGlzIHNob3VsZCBiZSBidWls
dCBvbiBub3ZhLWNvcmUsIEknbSBvcGVuIHRvPC9zcGFuPjwvcD4KPHAgc3R5bGU9
Im1hcmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0
LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5v
cm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7ICI+ZGlzY3Vzc2luZyB3aGF0IHRo
YXQgd291bGQgdGFrZS48L3NwYW4+PC9wPgo8cCBzdHlsZT0ibWFyZ2luOiAwLjBw
eCAwLjBweCAwLjBweCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAw
MDAwOyBtaW4taGVpZ2h0OiAxMy4wcHgiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2Vp
Z2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyAiPjwvc3Bhbj48YnI+
PC9wPgo8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBweDsg
OyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBzdHlsZT0iOyBm
b250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsgIj5UaGFu
a3MsPC9zcGFuPjwvcD4KPHAgc3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4w
cHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4g
c3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFs
OyA7ICI+QXJ0aHVyPC9zcGFuPjwvcD4KPGJyIGNsYXNzPSJBcHBsZS1pbnRlcmNo
YW5nZS1uZXdsaW5lIj48YnI+PC9kaXY+PGRpdj48YnI+PC9kaXY+ICA8ZGl2Pjxi
cj48L2Rpdj48ZGl2Pjxicj48L2Rpdj5PbiBTYXQsIERlYyAxOSwgMjAyNiBhdCA3
OjI2IEFNLCBEYW5pbG8gS3J1bW1yaWNoICZsdDs8YSBjbGFzcz0iIiBocmVmPSJt
YWlsdG86T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgNzoyNiBBTSwgRGFuaWxvIEty
dW1tcmljaCA8PGEgaHJlZj0iPmRha3JAa2VybmVsLm9yZzwvYT4mZ3Q7IHdyb3Rl
OjxibG9ja3F1b3RlIHR5cGU9ImNpdGUiIGNsYXNzPSJwcm90b25tYWlsX3F1b3Rl
Ij4gIE9uIFNhdCBEZWMgMTksIDIwMjYgYXQgOToyNyBBTSBDRVQsIEFydGh1ciBS
YXNtdXNzb24gd3JvdGU6Cjxicj4mZ3Q7IEkgYW0gd3JpdGluZyB0byBnYXRoZXIg
ZWFybHkgYXJjaGl0ZWN0dXJhbCBmZWVkYmFjayBiZWZvcmUgcHJlcGFyaW5nIGEK
PGJyPiZndDsgcGF0Y2ggc2VyaWVzIHRvIHVwc3RyZWFtIHZnc3AsIGEgR1BMLTIu
MCBwdXJlLUMgVkZJTyBtZWRpYXRlZCBkZXZpY2UKPGJyPiZndDsgKG1kZXYpIGhv
c3QgZHJpdmVyIChwcm9wb3NlZCBhdCBkcml2ZXJzL3ZmaW8vcGNpL3Znc3AvKSBm
b3IgR1NQLWNhcGFibGUKPGJyPiZndDsgTlZJRElBIEdQVXMgKFR1cmluZyBUVTEw
eCBhbmQgbmV3ZXIpLgo8YnI+Cjxicj5UaGUgTm92YSBkcml2ZXIgcHJvamVjdCBw
cm92aWRlcyB0aGUgZGVzaWduYXRlZCB1cHN0cmVhbSBzb2x1dGlvbiBmb3IgdGhl
Cjxicj5oYXJkd2FyZSBhbmQgZmVhdHVyZXMgZGVzY3JpYmVkIGFib3ZlLgo8YnI+
Cjxicj5BcyBhIGdlbmVyYWwgcnVsZSwgdGhlIGtlcm5lbCBkb2VzIG5vdCBhY2Nl
cHQgZHVwbGljYXRlIGVmZm9ydHMgdXBzdHJlYW0gWzFdLgo8YnI+Cjxicj5UaGFu
a3MsCjxicj5EYW5pbG8KPGJyPgo8YnI+WzFdIGh0dHBzOi8vZG9jcy5rZXJuZWwu
b3JnL3Byb2Nlc3MvMy5FYXJseS1zdGFnZS5odG1sI2Vhcmx5LWRpc2N1c3Npb24K
PGJyPjwvYmxvY2txdW90ZT48L2JvZHk+PC9odG1sPg==
--08df6e3ba7faf3b8dc4da0281b77d4f0f12fb1ad
Content-Type: application/pgp-keys; filename="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="; name="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tClZlcnNpb246IEdv
cGVuUEdQIDIuOC4wCkNvbW1lbnQ6IGh0dHBzOi8vZ29wZW5wZ3Aub3JnCgp4ak1F
Wk56UmRoWUpLd1lCQkFIYVJ3OEJBUWRBbTByeU5lL05KRzVKTnFGQ0h6aHE0K2Nw
aXZoM3Uvb0xwTElUCkFhL3Y2Z3JOSDJGeWRHaDFja0IyWjNCMUxtbHZJRHhoY25S
b2RYSkFkbWR3ZFM1cGJ6N0NqQVFRRmdvQVBnV0MKWk56UmRnUUxDUWNJQ1pDV2NJ
Q0wwR1RVSEFNVkNBb0VGZ0FDQVFJWkFRS2JBd0llQVJZaEJKNzhIQUxtNTBPbgov
RThzUjVad2dJdlFaTlFjQUFCZUZnRUF6c0NWOFVubG5NUTBPd1oreDlPVFBsZFhw
ZWZGcGd4MG5TVnphQ3JkCmtoVUEvamFYNnhrZ1pFVmFTN2h2cXlUcXg5bkNmaFZE
dWlkVUk3VnBQTW1UM0hFTnpqZ0VaTnpSZGhJS0t3WUIKQkFHWFZRRUZBUUVIUU0z
b3M3K2RxRk5qRFgwS0tTK3BhZ0NpK0JRVkRWY21MSnhSZnJQYzY5bzBBd0VJQjhK
NApCQmdXQ0FBcUJZSmszTkYyQ1pDV2NJQ0wwR1RVSEFLYkRCWWhCSjc4SEFMbTUw
T24vRThzUjVad2dJdlFaTlFjCkFBQzc0QUVBK2VIU0F1S2FhWHF5V2pIWGFkVFVH
cmFHdjk4RFBqT0U5WEJjdDdsbzNZOEJBSk1qV2RQQXFRNFAKKzJxdHR1UVhNdnox
enoyVVY5SDhqbFhqc2JreCtnZ0kKPUoyR0kKLS0tLS1FTkQgUEdQIFBVQkxJQyBL
RVkgQkxPQ0stLS0tLQ==
--08df6e3ba7faf3b8dc4da0281b77d4f0f12fb1ad--

--19075e2b40bbd2e2c62b45b095b1d47d8cb800a5--

--cd3fcd633cc63f0af0c1be69ce7e827e94e05e04--

--------9b409da33b845677d275eb54f49c991e8853bcf015dfcb1780d3fb510242a4fd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wnUEARYIACcFAmsmhmYJEJZwgIvQZNQcFiEEnvwcAubnQ6f8TyxHlnCAi9Bk
1BwAAJO1AP0V19B1fyDqG6/f+rsa3u7hg6Kk3XAMxXw6KmXJ7r0DZwEArX+K
0Te9lEgQBUOhK7tgjfn0N5xfH1UX0kQ6kMWgKAY=
=GcoV
-----END PGP SIGNATURE-----


--------9b409da33b845677d275eb54f49c991e8853bcf015dfcb1780d3fb510242a4fd--

