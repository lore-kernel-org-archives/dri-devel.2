Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A211B606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=Ut3hEUvn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6ABF810E67A;
	Sun, 20 Dec 2026 11:04:11 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96C8710E672
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 13:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1797686797; x=1797945997;
 bh=eieBsFWLV9krZw9PFoKPjtE3TO2sKo35iPDiwKn4huc=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Ut3hEUvnrI2moJJPr8Juqj/9lanYZjDhy3OkMd7GtlQ5o73PetICIhQnVZfk+TJs3
 f3NvJbCBklGglUCRnUNoRc+V3s9hqF3L73x0XNeZxxtQr/E51gaAlHLdUD/kb8xLor
 hBl3PbhPw4atVmHFQ3wAgC0cgtnHHB4nXyUxBni0m+XlJ82VNmZtNF/io7BV+Zp/4l
 p1jRgYnzNi1bOw91nkPz+hM9MYM6AxrYxjSh4PtQc03REDLxjbiyeT7D8aZ7dj0cSO
 ESwSe0qGjjzxCudwvYBZjCi58sx7CH12WM/3XQ3lVV/DKpPdpcmjdAQCffvL4R3R/Z
 +c159XzlfipwQ==
Date: Sat, 19 Dec 2026 13:26:31 +0000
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
Message-ID: <ILHsHE_WBRbM9i_4gx6Mp8ufqUl_eBpvvM_dmIZ6OPdFpBgF6JOLNsb4DCZ9KJDKv4q8iXopL7R0dRR9qy6AXH0PhD0s9BEsETTnqvPgKd0=@vgpu.io>
In-Reply-To: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 559a01e49bdfe1c25978255526e0876f761ec3c2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha256;
 boundary="------779abb64b9ea13dd81fea3cfc8b8b549625bb5e062751998b361c67b7d4555dc";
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
--------779abb64b9ea13dd81fea3cfc8b8b549625bb5e062751998b361c67b7d4555dc
Content-Type: multipart/mixed;boundary=9974d623a0bbb830ffc6568963e287d53775b7f9

--9974d623a0bbb830ffc6568963e287d53775b7f9
Content-Type: multipart/alternative;boundary=bbf55b23d38d9f38927122d68e4da9f861bc2b0d

--bbf55b23d38d9f38927122d68e4da9f861bc2b0d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Sat Dec 19, 2026 at 1:26 PM CET, Danilo Krummrich wrote: =
 &gt; The Nova driver project provides the designated upstream solution for=
 =
 &gt; the hardware and features described above. =
 =
 =
 Hi Danilo, =
 =
 =
 Nova's vGPU path (Zhi's vGPU manager and VFIO variant driver on =
 nova-core) is SR-IOV based, so it only covers NVIDIA's vGPU-capable =
 parts. vgsp targets the GPUs it does not: GeForce and other non-SR-IOV =
 parts, running unmodified stock guest drivers. =
 =
 =
 Is mediated sharing of non-SR-IOV GPUs planned for Nova? If so, please =
 point me to it and I'll align with it rather than duplicate it. =
 =
 =
 If the answer is that this should be built on nova-core, I'm open to =
 discussing what that would take. =
 =
 =
 Thanks, =
 Arthur =
 =
 =

 =
 =
 =
 =
On Sat, Dec 19, 2026 at 7:26 AM, Danilo Krummrich &lt; =
dakr@kernel.org&gt; wrote: =

  On Sat Dec 19, 2026 at 9:27 AM CET, Arthur Rasmusson wrote: =
 =
&gt; I am writing to gather early architectural feedback before preparing a=
 =
 =
&gt; patch series to upstream vgsp, a GPL-2.0 pure-C VFIO mediated device =
 =
&gt; (mdev) host driver (proposed at drivers/vfio/pci/vgsp/) for GSP-capabl=
e =
 =
&gt; NVIDIA GPUs (Turing TU10x and newer). =
 =
 =
 =
The Nova driver project provides the designated upstream solution for the =
 =
hardware and features described above. =
 =
 =
 =
As a general rule, the kernel does not accept duplicate efforts upstream [1=
]. =
 =
 =
 =
Thanks, =
 =
Danilo =
 =
 =
 =
[1] https://docs.kernel.org/process/3.Early-stage.html#early-discussion

--bbf55b23d38d9f38927122d68e4da9f861bc2b0d
Content-Type: multipart/related;boundary=3a2d5d58638e784218f8c40b64bcdf2b0e37e2da

--3a2d5d58638e784218f8c40b64bcdf2b0e37e2da
Content-Type: text/html;charset=utf-8
Content-Transfer-Encoding: base64

PGh0bWw+PGhlYWQ+PC9oZWFkPjxib2R5PjxkaXYgZGlyPSJhdXRvIj4KIDxwIHN0
eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQt
dGV4dC1zdHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0
OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyI+T24gU2F0IERlYyAxOSwg
MjAyNiBhdCAxOjI2IFBNIENFVCwgRGFuaWxvIEtydW1tcmljaCB3cm90ZTo8L3Nw
YW4+PC9wPiAKIDxwIHN0eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAu
MHB4OyA7IC13ZWJraXQtdGV4dC1zdHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxl
PSI7IGZvbnQtd2VpZ2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyI+
Jmd0OyBUaGUgTm92YSBkcml2ZXIgcHJvamVjdCBwcm92aWRlcyB0aGUgZGVzaWdu
YXRlZCB1cHN0cmVhbSBzb2x1dGlvbiBmb3I8L3NwYW4+PC9wPiAKIDxwIHN0eWxl
PSJtYXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4
dC1zdHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBu
b3JtYWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyI+Jmd0OyB0aGUgaGFyZHdhcmUg
YW5kIGZlYXR1cmVzIGRlc2NyaWJlZCBhYm92ZS48L3NwYW4+PC9wPiAKIDxwIHN0
eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQt
dGV4dC1zdHJva2U6ICMwMDAwMDA7IG1pbi1oZWlnaHQ6IDEzLjBweCI+PHNwYW4g
c3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFs
OyA7Ij48L3NwYW4+PGJyPjwvcD4gCiA8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAw
LjBweCAwLjBweCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAw
Ij48c3BhbiBzdHlsZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxl
OiBub3JtYWw7IDsiPkhpIERhbmlsbyw8L3NwYW4+PC9wPiAKIDxwIHN0eWxlPSJt
YXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1z
dHJva2U6ICMwMDAwMDA7IG1pbi1oZWlnaHQ6IDEzLjBweCI+PHNwYW4gc3R5bGU9
IjsgZm9udC13ZWlnaHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7Ij48
L3NwYW4+PGJyPjwvcD4gCiA8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAw
LjBweCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3Bh
biBzdHlsZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3Jt
YWw7IDsiPk5vdmEncyB2R1BVIHBhdGggKFpoaSdzIHZHUFUgbWFuYWdlciBhbmQg
VkZJTyB2YXJpYW50IGRyaXZlciBvbjwvc3Bhbj48L3A+IAogPHAgc3R5bGU9Im1h
cmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0
cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1h
bDsgZm9udC1zdHlsZTogbm9ybWFsOyA7Ij5ub3ZhLWNvcmUpIGlzIFNSLUlPViBi
YXNlZCwgc28gaXQgb25seSBjb3ZlcnMgTlZJRElBJ3MgdkdQVS1jYXBhYmxlPC9z
cGFuPjwvcD4gCiA8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAw
LjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBzdHls
ZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsi
PnBhcnRzLiB2Z3NwIHRhcmdldHMgdGhlIEdQVXMgaXQgZG9lcyBub3Q6IEdlRm9y
Y2UgYW5kIG90aGVyIG5vbi1TUi1JT1Y8L3NwYW4+PC9wPiAKIDxwIHN0eWxlPSJt
YXJnaW46IDAuMHB4IDAuMHB4IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1z
dHJva2U6ICMwMDAwMDAiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3Jt
YWw7IGZvbnQtc3R5bGU6IG5vcm1hbDsgOyI+cGFydHMsIHJ1bm5pbmcgdW5tb2Rp
ZmllZCBzdG9jayBndWVzdCBkcml2ZXJzLjwvc3Bhbj48L3A+IAogPHAgc3R5bGU9
Im1hcmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0
LXN0cm9rZTogIzAwMDAwMDsgbWluLWhlaWdodDogMTMuMHB4Ij48c3BhbiBzdHls
ZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsi
Pjwvc3Bhbj48YnI+PC9wPiAKIDxwIHN0eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4
IDAuMHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1zdHJva2U6ICMwMDAwMDAiPjxz
cGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3JtYWw7IGZvbnQtc3R5bGU6IG5v
cm1hbDsgOyI+SXMgbWVkaWF0ZWQgc2hhcmluZyBvZiBub24tU1ItSU9WIEdQVXMg
cGxhbm5lZCBmb3IgTm92YT8gSWYgc28sIHBsZWFzZTwvc3Bhbj48L3A+IAogPHAg
c3R5bGU9Im1hcmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtp
dC10ZXh0LXN0cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWln
aHQ6IG5vcm1hbDsgZm9udC1zdHlsZTogbm9ybWFsOyA7Ij5wb2ludCBtZSB0byBp
dCBhbmQgSSdsbCBhbGlnbiB3aXRoIGl0IHJhdGhlciB0aGFuIGR1cGxpY2F0ZSBp
dC48L3NwYW4+PC9wPiAKIDxwIHN0eWxlPSJtYXJnaW46IDAuMHB4IDAuMHB4IDAu
MHB4IDAuMHB4OyA7IC13ZWJraXQtdGV4dC1zdHJva2U6ICMwMDAwMDA7IG1pbi1o
ZWlnaHQ6IDEzLjBweCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1h
bDsgZm9udC1zdHlsZTogbm9ybWFsOyA7Ij48L3NwYW4+PGJyPjwvcD4gCiA8cCBz
dHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBweDsgOyAtd2Via2l0
LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBzdHlsZT0iOyBmb250LXdlaWdo
dDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsiPklmIHRoZSBhbnN3ZXIg
aXMgdGhhdCB0aGlzIHNob3VsZCBiZSBidWlsdCBvbiBub3ZhLWNvcmUsIEknbSBv
cGVuIHRvPC9zcGFuPjwvcD4gCiA8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBw
eCAwLjBweCAwLjBweDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48
c3BhbiBzdHlsZT0iOyBmb250LXdlaWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBu
b3JtYWw7IDsiPmRpc2N1c3Npbmcgd2hhdCB0aGF0IHdvdWxkIHRha2UuPC9zcGFu
PjwvcD4gCiA8cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBw
eDsgOyAtd2Via2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwOyBtaW4taGVpZ2h0OiAx
My4wcHgiPjxzcGFuIHN0eWxlPSI7IGZvbnQtd2VpZ2h0OiBub3JtYWw7IGZvbnQt
c3R5bGU6IG5vcm1hbDsgOyI+PC9zcGFuPjxicj48L3A+IAogPHAgc3R5bGU9Im1h
cmdpbjogMC4wcHggMC4wcHggMC4wcHggMC4wcHg7IDsgLXdlYmtpdC10ZXh0LXN0
cm9rZTogIzAwMDAwMCI+PHNwYW4gc3R5bGU9IjsgZm9udC13ZWlnaHQ6IG5vcm1h
bDsgZm9udC1zdHlsZTogbm9ybWFsOyA7Ij5UaGFua3MsPC9zcGFuPjwvcD4gCiA8
cCBzdHlsZT0ibWFyZ2luOiAwLjBweCAwLjBweCAwLjBweCAwLjBweDsgOyAtd2Vi
a2l0LXRleHQtc3Ryb2tlOiAjMDAwMDAwIj48c3BhbiBzdHlsZT0iOyBmb250LXdl
aWdodDogbm9ybWFsOyBmb250LXN0eWxlOiBub3JtYWw7IDsiPkFydGh1cjwvc3Bh
bj48L3A+IAogPGJyIGNsYXNzPSJBcHBsZS1pbnRlcmNoYW5nZS1uZXdsaW5lIj4K
IDxicj4KPC9kaXY+IAo8ZGl2PiAKIDxicj4gCjwvZGl2Pk9uIFNhdCwgRGVjIDE5
LCAyMDI2IGF0IDc6MjYgQU0sIERhbmlsbyBLcnVtbXJpY2ggJmx0OyAKPGEgaHJl
Zj0ibWFpbHRvOk9uIFNhdCwgRGVjIDE5LCAyMDI2IGF0IDc6MjYgQU0sIERhbmls
byBLcnVtbXJpY2ggPDxhIGhyZWY9IiBjbGFzcz0iIj5kYWtyQGtlcm5lbC5vcmc8
L2E+Jmd0OyB3cm90ZTogCjxibG9ja3F1b3RlIGNsYXNzPSJwcm90b25tYWlsX3F1
b3RlIiB0eXBlPSJjaXRlIj4KICBPbiBTYXQgRGVjIDE5LCAyMDI2IGF0IDk6Mjcg
QU0gQ0VULCBBcnRodXIgUmFzbXVzc29uIHdyb3RlOiAKIDxicj4mZ3Q7IEkgYW0g
d3JpdGluZyB0byBnYXRoZXIgZWFybHkgYXJjaGl0ZWN0dXJhbCBmZWVkYmFjayBi
ZWZvcmUgcHJlcGFyaW5nIGEgCiA8YnI+Jmd0OyBwYXRjaCBzZXJpZXMgdG8gdXBz
dHJlYW0gdmdzcCwgYSBHUEwtMi4wIHB1cmUtQyBWRklPIG1lZGlhdGVkIGRldmlj
ZSAKIDxicj4mZ3Q7IChtZGV2KSBob3N0IGRyaXZlciAocHJvcG9zZWQgYXQgZHJp
dmVycy92ZmlvL3BjaS92Z3NwLykgZm9yIEdTUC1jYXBhYmxlIAogPGJyPiZndDsg
TlZJRElBIEdQVXMgKFR1cmluZyBUVTEweCBhbmQgbmV3ZXIpLiAKIDxicj4gCiA8
YnI+VGhlIE5vdmEgZHJpdmVyIHByb2plY3QgcHJvdmlkZXMgdGhlIGRlc2lnbmF0
ZWQgdXBzdHJlYW0gc29sdXRpb24gZm9yIHRoZSAKIDxicj5oYXJkd2FyZSBhbmQg
ZmVhdHVyZXMgZGVzY3JpYmVkIGFib3ZlLiAKIDxicj4gCiA8YnI+QXMgYSBnZW5l
cmFsIHJ1bGUsIHRoZSBrZXJuZWwgZG9lcyBub3QgYWNjZXB0IGR1cGxpY2F0ZSBl
ZmZvcnRzIHVwc3RyZWFtIFsxXS4gCiA8YnI+IAogPGJyPlRoYW5rcywgCiA8YnI+
RGFuaWxvIAogPGJyPiAKIDxicj5bMV0gaHR0cHM6Ly9kb2NzLmtlcm5lbC5vcmcv
cHJvY2Vzcy8zLkVhcmx5LXN0YWdlLmh0bWwjZWFybHktZGlzY3Vzc2lvbiAKIDxi
cj4gCjwvYmxvY2txdW90ZT48L2JvZHk+PC9odG1sPg==
--3a2d5d58638e784218f8c40b64bcdf2b0e37e2da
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
--3a2d5d58638e784218f8c40b64bcdf2b0e37e2da--

--bbf55b23d38d9f38927122d68e4da9f861bc2b0d--

--9974d623a0bbb830ffc6568963e287d53775b7f9--

--------779abb64b9ea13dd81fea3cfc8b8b549625bb5e062751998b361c67b7d4555dc
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wnUEARYIACcFAmsmhfkJEJZwgIvQZNQcFiEEnvwcAubnQ6f8TyxHlnCAi9Bk
1BwAAKgYAP9sN6cumpir2JB75v7KMV1zVxQiv54a0KGnxGCrRki3CwEAw5hz
Rq4ATNEdsAoFy6Im8y9at0xZkeu4FlYulwkanw8=
=OrE6
-----END PGP SIGNATURE-----


--------779abb64b9ea13dd81fea3cfc8b8b549625bb5e062751998b361c67b7d4555dc--

