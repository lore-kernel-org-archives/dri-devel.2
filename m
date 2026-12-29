Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C78F2606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:20:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=oKDzg/Y6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1CA8810F497;
	Tue, 29 Dec 2026 10:20:17 +0000 (UTC)
Received: from mail-4327.protonmail.ch (mail-4327.protonmail.ch [185.70.43.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0292710E0D7
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 02:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
 s=protonmail2; t=1798511830; x=1798771030;
 bh=+XrOEa9y1A9ev0AWAC/xkqG+JSxXfl0dMolHvuCVsDo=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=oKDzg/Y6qZTRqQfK6mmgn4QM7RZcuqCLK/fBmv/18RPY/JWmCROmWg3fx72um8mQM
 6YMsuEtfrV7W+RTBSXHaJEljYeUpX+Z/Yki3Ok5gq+zN7pMWxR2oHtRIF1gxrKXHFi
 ICVzTGxWHGNMT6FZWxOJPGN3Ifg9b4X89dyH7e6TOHfK6GbBgDOP0a10MLw37hgO1p
 UBnyJLko19BIVdKwbJEwhvVclvoYNEhUWcHbv8DKGTMxT65s/WlChMG+TKcGQZUGUM
 ddujsCnN7BpiG9N+Qy4ol8k5By40/JNXpnUpGV2RqE/+xkww6BNNI6HOr1VVkzzlzk
 24NkVv6nzSOgw==
Date: Tue, 29 Dec 2026 02:37:07 +0000
To: Danilo Krummrich <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Silas_M=C3=BCller?= <github@silasmueller.de>,
 "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>,
 "kevin.tian@intel.com" <kevin.tian@intel.com>,
 "kwankhede@nvidia.com" <kwankhede@nvidia.com>,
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
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "zhiw@nvidia.com" <zhiw@nvidia.com>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <rIdgOA9xiccUwJS3gl14U8jH8BtSOUvzElQWLlMYDaLcbV5wfvHNbibdzdB1PTEkZvMxssR3XKloHa-4LA4x4EKRSx680U-aXokj-j7ejCg=@vgpu.io>
In-Reply-To: <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io>
 <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
 <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
 <1725902202.211188.1798014227305@webmail.strato.de>
 <dJvMI4I5o5J2-6pnZQMOriQjOIDf7YnXqItGHJVC9rqrQ4UFUq6xu58W_-fWZItSWdRtI3R0F3ajAFnrXJOMM1Fj6iIanCX0ktjK7xIGpfM=@vgpu.io>
 <DNSK6003BFIG.FBZX2NJH6V8L@nvidia.com>
 <FF7qWc06EUKtNuXR4Zg5oDfwS4JpH2HAEkxBUZKeaDXawI-32JyjfK9BGzysZ_B8UDV0SwnhY71FiQqRIdDwRxo_lJrwgf9zNmIRlb24ORs=@vgpu.io>
 <DNVV8HI4CQ1P.1W0P51QHXOF91@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 6edb66b16287c24244b20cb8d89cb08082afa559
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature";
 micalg=pgp-sha256;
 boundary="------6382195f32b7d882f311b93f2f9e91f74f3ac2394ba857229fe78d510d0b9e38";
 charset=utf-8
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
--------6382195f32b7d882f311b93f2f9e91f74f3ac2394ba857229fe78d510d0b9e38
Content-Type: multipart/mixed;boundary=758e825570c34d7ab05860efd34e1f89c1aee99d

--758e825570c34d7ab05860efd34e1f89c1aee99d
Content-Type: multipart/alternative;boundary=565c5363901ae7393a5394c3ec8e6afe2323e9d9

--565c5363901ae7393a5394c3ec8e6afe2323e9d9
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

Danilo, no desire to cause friction. I have spent an enormous amount of tim=
e and energy working on this project which has spanned more than half a dec=
ade. I would be happy to contribute in whatever way is aligned to the prese=
nt goals of the Nova project, in parts that are presently planned.
Arthur
  =

On Sun, Dec 27, 2026 at 5:24 PM, Danilo Krummrich &lt;dakr@kernel.org&gt; w=
rote:  On Thu Dec 24, 2026 at 7:09 AM CET, Arthur Rasmusson wrote:

&gt; Kernel governance calls for judging architecture on technical merit an=
d

&gt; community benefit (Documentation/process/code-of-conduct.rst,

&gt; Documentation/process/3.Early-stage.rst), not vendor SKU boundaries. A=


&gt; blanket refusal from an employee of the vendor enforcing that restrict=
ion

&gt; warrants open technical review by the broader DRM, VFIO, and Nova

&gt; maintainership.



I do not plan to engage with this any further. For the reasons below, I don=
't

think this is a good use of time.



However, since this is going in a questionable direction, I want to say a f=
ew

words from a broader kernel maintainer perspective that also goes beyond th=
e

Nova project.



There seems to be an expectation that maintainers, reviewers, contributors =
and

the broader community (have to) engage with, technically evaluate or even

eventually accept proposals or code.



Maintainers have to consider many aspects beyond pure technical evaluation.=
 For

instance, it is important to consider whether a contribution fits the statu=
s of

a project, and whether the maintainers and core contributors find a contrib=
ution

valuable enough, have the capacity to guide it, and are willing to take

responsibility for its integration and long-term maintenance.



Especially when a contribution reaches a certain size and complexity, trust=


becomes increasingly important, as maintainers might not even have the capa=
city

to maintain the proposed code themselves.



The obligation to convince maintainers, contributors and the community that=


something is worth spending their time on is on the contributor.



It is their responsibility to prove that they can produce something that is=


considered valuable for the project and that they are capable and willing t=
o do

the necessary work to earn the trust of the maintainers and the community.



In this case, we are talking about a proposal to consider inclusion of a pr=
oject

which is neither aligned with the Nova project nor _anywhere close_ to the

standards the kernel and the Nova project expect. It is presented in what r=
eads

like an LLM-generated mail from an author who, AFAICT, has not previously

participated in the kernel community.



Considering the above, none of this is convincing in any way. And immediate=
ly

following up by questioning the integrity of maintainers and contributors -=
 who

have spent many years growing and improving the driver, the ecosystem and t=
he

kernel in general - after receiving pushback is a good way to burn trust fo=
r

good.



One of the reasons I asked Alexandre to step up as co-maintainer back then =
was

that I trust him to help steer the project towards becoming a gold-standard=


upstream driver, with the upstream community's interests in mind. His NAK i=
s

entirely consistent with those goals.



Thanks,

Danilo

--565c5363901ae7393a5394c3ec8e6afe2323e9d9
Content-Type: multipart/related;boundary=3dfff14d6c60a36f9e2d8debf4f9d193815b0fb7

--3dfff14d6c60a36f9e2d8debf4f9d193815b0fb7
Content-Type: text/html;charset=utf-8
Content-Transfer-Encoding: base64

PGh0bWw+PGhlYWQ+PC9oZWFkPjxib2R5PiAgIDxkaXYgZGlyPSJhdXRvIj5EYW5p
bG8sIG5vIGRlc2lyZSB0byBjYXVzZSBmcmljdGlvbi4gSSBoYXZlIHNwZW50IGFu
IGVub3Jtb3VzIGFtb3VudCBvZiB0aW1lIGFuZCBlbmVyZ3kgd29ya2luZyBvbiB0
aGlzIHByb2plY3Qgd2hpY2ggaGFzIHNwYW5uZWQgbW9yZSB0aGFuIGhhbGYgYSBk
ZWNhZGUuIEkgd291bGQgYmUgaGFwcHkgdG8gY29udHJpYnV0ZSBpbiB3aGF0ZXZl
ciB3YXkgaXMgYWxpZ25lZCB0byB0aGUgcHJlc2VudCBnb2FscyBvZiB0aGUgTm92
YSBwcm9qZWN0LCBpbiBwYXJ0cyB0aGF0IGFyZSBwcmVzZW50bHkgcGxhbm5lZC48
L2Rpdj48ZGl2IGRpcj0iYXV0byI+PGJyPjwvZGl2PjxkaXYgZGlyPSJhdXRvIj5B
cnRodXI8L2Rpdj48ZGl2Pjxicj48L2Rpdj4gIDxkaXY+PGJyPjwvZGl2PjxkaXY+
PGJyPjwvZGl2Pk9uIFN1biwgRGVjIDI3LCAyMDI2IGF0IDU6MjQgUE0sIERhbmls
byBLcnVtbXJpY2ggJmx0OzxhIGNsYXNzPSIiIGhyZWY9Im1haWx0bzpPbiBTdW4s
IERlYyAyNywgMjAyNiBhdCA1OjI0IFBNLCBEYW5pbG8gS3J1bW1yaWNoIDw8YSBo
cmVmPSI+ZGFrckBrZXJuZWwub3JnPC9hPiZndDsgd3JvdGU6PGJsb2NrcXVvdGUg
dHlwZT0iY2l0ZSIgY2xhc3M9InByb3Rvbm1haWxfcXVvdGUiPiAgT24gVGh1IERl
YyAyNCwgMjAyNiBhdCA3OjA5IEFNIENFVCwgQXJ0aHVyIFJhc211c3NvbiB3cm90
ZToKPGJyPiZndDsgS2VybmVsIGdvdmVybmFuY2UgY2FsbHMgZm9yIGp1ZGdpbmcg
YXJjaGl0ZWN0dXJlIG9uIHRlY2huaWNhbCBtZXJpdCBhbmQKPGJyPiZndDsgY29t
bXVuaXR5IGJlbmVmaXQgKERvY3VtZW50YXRpb24vcHJvY2Vzcy9jb2RlLW9mLWNv
bmR1Y3QucnN0LAo8YnI+Jmd0OyBEb2N1bWVudGF0aW9uL3Byb2Nlc3MvMy5FYXJs
eS1zdGFnZS5yc3QpLCBub3QgdmVuZG9yIFNLVSBib3VuZGFyaWVzLiBBCjxicj4m
Z3Q7IGJsYW5rZXQgcmVmdXNhbCBmcm9tIGFuIGVtcGxveWVlIG9mIHRoZSB2ZW5k
b3IgZW5mb3JjaW5nIHRoYXQgcmVzdHJpY3Rpb24KPGJyPiZndDsgd2FycmFudHMg
b3BlbiB0ZWNobmljYWwgcmV2aWV3IGJ5IHRoZSBicm9hZGVyIERSTSwgVkZJTywg
YW5kIE5vdmEKPGJyPiZndDsgbWFpbnRhaW5lcnNoaXAuCjxicj4KPGJyPkkgZG8g
bm90IHBsYW4gdG8gZW5nYWdlIHdpdGggdGhpcyBhbnkgZnVydGhlci4gRm9yIHRo
ZSByZWFzb25zIGJlbG93LCBJIGRvbid0Cjxicj50aGluayB0aGlzIGlzIGEgZ29v
ZCB1c2Ugb2YgdGltZS4KPGJyPgo8YnI+SG93ZXZlciwgc2luY2UgdGhpcyBpcyBn
b2luZyBpbiBhIHF1ZXN0aW9uYWJsZSBkaXJlY3Rpb24sIEkgd2FudCB0byBzYXkg
YSBmZXcKPGJyPndvcmRzIGZyb20gYSBicm9hZGVyIGtlcm5lbCBtYWludGFpbmVy
IHBlcnNwZWN0aXZlIHRoYXQgYWxzbyBnb2VzIGJleW9uZCB0aGUKPGJyPk5vdmEg
cHJvamVjdC4KPGJyPgo8YnI+VGhlcmUgc2VlbXMgdG8gYmUgYW4gZXhwZWN0YXRp
b24gdGhhdCBtYWludGFpbmVycywgcmV2aWV3ZXJzLCBjb250cmlidXRvcnMgYW5k
Cjxicj50aGUgYnJvYWRlciBjb21tdW5pdHkgKGhhdmUgdG8pIGVuZ2FnZSB3aXRo
LCB0ZWNobmljYWxseSBldmFsdWF0ZSBvciBldmVuCjxicj5ldmVudHVhbGx5IGFj
Y2VwdCBwcm9wb3NhbHMgb3IgY29kZS4KPGJyPgo8YnI+TWFpbnRhaW5lcnMgaGF2
ZSB0byBjb25zaWRlciBtYW55IGFzcGVjdHMgYmV5b25kIHB1cmUgdGVjaG5pY2Fs
IGV2YWx1YXRpb24uIEZvcgo8YnI+aW5zdGFuY2UsIGl0IGlzIGltcG9ydGFudCB0
byBjb25zaWRlciB3aGV0aGVyIGEgY29udHJpYnV0aW9uIGZpdHMgdGhlIHN0YXR1
cyBvZgo8YnI+YSBwcm9qZWN0LCBhbmQgd2hldGhlciB0aGUgbWFpbnRhaW5lcnMg
YW5kIGNvcmUgY29udHJpYnV0b3JzIGZpbmQgYSBjb250cmlidXRpb24KPGJyPnZh
bHVhYmxlIGVub3VnaCwgaGF2ZSB0aGUgY2FwYWNpdHkgdG8gZ3VpZGUgaXQsIGFu
ZCBhcmUgd2lsbGluZyB0byB0YWtlCjxicj5yZXNwb25zaWJpbGl0eSBmb3IgaXRz
IGludGVncmF0aW9uIGFuZCBsb25nLXRlcm0gbWFpbnRlbmFuY2UuCjxicj4KPGJy
PkVzcGVjaWFsbHkgd2hlbiBhIGNvbnRyaWJ1dGlvbiByZWFjaGVzIGEgY2VydGFp
biBzaXplIGFuZCBjb21wbGV4aXR5LCB0cnVzdAo8YnI+YmVjb21lcyBpbmNyZWFz
aW5nbHkgaW1wb3J0YW50LCBhcyBtYWludGFpbmVycyBtaWdodCBub3QgZXZlbiBo
YXZlIHRoZSBjYXBhY2l0eQo8YnI+dG8gbWFpbnRhaW4gdGhlIHByb3Bvc2VkIGNv
ZGUgdGhlbXNlbHZlcy4KPGJyPgo8YnI+VGhlIG9ibGlnYXRpb24gdG8gY29udmlu
Y2UgbWFpbnRhaW5lcnMsIGNvbnRyaWJ1dG9ycyBhbmQgdGhlIGNvbW11bml0eSB0
aGF0Cjxicj5zb21ldGhpbmcgaXMgd29ydGggc3BlbmRpbmcgdGhlaXIgdGltZSBv
biBpcyBvbiB0aGUgY29udHJpYnV0b3IuCjxicj4KPGJyPkl0IGlzIHRoZWlyIHJl
c3BvbnNpYmlsaXR5IHRvIHByb3ZlIHRoYXQgdGhleSBjYW4gcHJvZHVjZSBzb21l
dGhpbmcgdGhhdCBpcwo8YnI+Y29uc2lkZXJlZCB2YWx1YWJsZSBmb3IgdGhlIHBy
b2plY3QgYW5kIHRoYXQgdGhleSBhcmUgY2FwYWJsZSBhbmQgd2lsbGluZyB0byBk
bwo8YnI+dGhlIG5lY2Vzc2FyeSB3b3JrIHRvIGVhcm4gdGhlIHRydXN0IG9mIHRo
ZSBtYWludGFpbmVycyBhbmQgdGhlIGNvbW11bml0eS4KPGJyPgo8YnI+SW4gdGhp
cyBjYXNlLCB3ZSBhcmUgdGFsa2luZyBhYm91dCBhIHByb3Bvc2FsIHRvIGNvbnNp
ZGVyIGluY2x1c2lvbiBvZiBhIHByb2plY3QKPGJyPndoaWNoIGlzIG5laXRoZXIg
YWxpZ25lZCB3aXRoIHRoZSBOb3ZhIHByb2plY3Qgbm9yIF9hbnl3aGVyZSBjbG9z
ZV8gdG8gdGhlCjxicj5zdGFuZGFyZHMgdGhlIGtlcm5lbCBhbmQgdGhlIE5vdmEg
cHJvamVjdCBleHBlY3QuIEl0IGlzIHByZXNlbnRlZCBpbiB3aGF0IHJlYWRzCjxi
cj5saWtlIGFuIExMTS1nZW5lcmF0ZWQgbWFpbCBmcm9tIGFuIGF1dGhvciB3aG8s
IEFGQUlDVCwgaGFzIG5vdCBwcmV2aW91c2x5Cjxicj5wYXJ0aWNpcGF0ZWQgaW4g
dGhlIGtlcm5lbCBjb21tdW5pdHkuCjxicj4KPGJyPkNvbnNpZGVyaW5nIHRoZSBh
Ym92ZSwgbm9uZSBvZiB0aGlzIGlzIGNvbnZpbmNpbmcgaW4gYW55IHdheS4gQW5k
IGltbWVkaWF0ZWx5Cjxicj5mb2xsb3dpbmcgdXAgYnkgcXVlc3Rpb25pbmcgdGhl
IGludGVncml0eSBvZiBtYWludGFpbmVycyBhbmQgY29udHJpYnV0b3JzIC0gd2hv
Cjxicj5oYXZlIHNwZW50IG1hbnkgeWVhcnMgZ3Jvd2luZyBhbmQgaW1wcm92aW5n
IHRoZSBkcml2ZXIsIHRoZSBlY29zeXN0ZW0gYW5kIHRoZQo8YnI+a2VybmVsIGlu
IGdlbmVyYWwgLSBhZnRlciByZWNlaXZpbmcgcHVzaGJhY2sgaXMgYSBnb29kIHdh
eSB0byBidXJuIHRydXN0IGZvcgo8YnI+Z29vZC4KPGJyPgo8YnI+T25lIG9mIHRo
ZSByZWFzb25zIEkgYXNrZWQgQWxleGFuZHJlIHRvIHN0ZXAgdXAgYXMgY28tbWFp
bnRhaW5lciBiYWNrIHRoZW4gd2FzCjxicj50aGF0IEkgdHJ1c3QgaGltIHRvIGhl
bHAgc3RlZXIgdGhlIHByb2plY3QgdG93YXJkcyBiZWNvbWluZyBhIGdvbGQtc3Rh
bmRhcmQKPGJyPnVwc3RyZWFtIGRyaXZlciwgd2l0aCB0aGUgdXBzdHJlYW0gY29t
bXVuaXR5J3MgaW50ZXJlc3RzIGluIG1pbmQuIEhpcyBOQUsgaXMKPGJyPmVudGly
ZWx5IGNvbnNpc3RlbnQgd2l0aCB0aG9zZSBnb2Fscy4KPGJyPgo8YnI+VGhhbmtz
LAo8YnI+RGFuaWxvCjxicj48L2Jsb2NrcXVvdGU+PC9ib2R5PjwvaHRtbD4=
--3dfff14d6c60a36f9e2d8debf4f9d193815b0fb7
Content-Type: application/pgp-keys; filename="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="; name="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="=?utf-8?B?cHVibGljS2V5IC0gYXJ0aHVyQHZncHUuaW8gLSAweDlFRkMxQzAyLmFzYw==?="

LS0tLS1CRUdJTiBQR1AgUFVCTElDIEtFWSBCTE9DSy0tLS0tCkNvbW1lbnQ6IGh0
dHBzOi8vZ29wZW5wZ3Aub3JnClZlcnNpb246IEdvcGVuUEdQIDIuOC4wCgp4ak1F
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
--3dfff14d6c60a36f9e2d8debf4f9d193815b0fb7--

--565c5363901ae7393a5394c3ec8e6afe2323e9d9--

--758e825570c34d7ab05860efd34e1f89c1aee99d--

--------6382195f32b7d882f311b93f2f9e91f74f3ac2394ba857229fe78d510d0b9e38
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wnUEARYIACcFAmszHMQJEJZwgIvQZNQcFiEEnvwcAubnQ6f8TyxHlnCAi9Bk
1BwAABssAQDAMKB3vaZRJxuqzGcBWYOC6V1chqZvFvLjj3TUh5u6FgD7BArR
Irb7pZLtvsVo64ej0C4zbGuQ7TK1yoLGuVOQEQo=
=otM5
-----END PGP SIGNATURE-----


--------6382195f32b7d882f311b93f2f9e91f74f3ac2394ba857229fe78d510d0b9e38--

