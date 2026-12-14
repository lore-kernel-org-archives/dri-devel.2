Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F3C606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=fQX9iKQX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DOIK5Xce
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3249B10EC17;
	Mon, 14 Dec 2026 23:51:56 +0000 (UTC)
Received: from flow-b6-smtp.messagingengine.com
 (flow-b6-smtp.messagingengine.com [202.12.124.141])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0CB9C10EC17
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 23:51:44 +0000 (UTC)
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
 by mailflow.stl.internal (Postfix) with ESMTP id 16D9B1304FEE
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 18:51:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 18:51:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
 cc:cc:content-transfer-encoding:content-type:content-type:date
 :date:from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to; s=fm3; t=1797292297;
 x=1797299497; bh=EvxmE9UDWpZlHjuqfjG8ECzNrFPudw79NywmRrR6Nsw=; b=
 fQX9iKQX0N8gSiLQlBreqzKShkjwm/vScIZ0zURCjFwBxGSXL8wGPMjNSiiv8mzK
 m3jZ62hr8Qgyqz7NyndicM3wjnswVXY21uZEgj8fwqULPPjEJQ/juVJdkWRgxcAT
 ByhFGY+cJk6mGtGidjJ6UEnfUeMGAH/Ui5rlh7P2bI0y7Lbw+xgG6U82nfR84rWA
 yzLn0KNBSgV17emXt/ToOl397RZx5t8hPmpqjaLg+hSPn735q7VfloEf4eVYu1yb
 HHKa9lmgFYjWMNubYs2RXVgUUDuV8RTdKpFxLbwvoGXSs26JMEeRLS4VgDYv7g74
 K2Ll2+wsjEEPLYi8pkzWDA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:content-type:date:date:feedback-id:feedback-id
 :from:from:in-reply-to:in-reply-to:message-id:mime-version
 :references:reply-to:subject:subject:to:to:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797292297; x=
 1797299497; bh=EvxmE9UDWpZlHjuqfjG8ECzNrFPudw79NywmRrR6Nsw=; b=D
 OIK5XcehIk88Ic79ENQjKp6BJJXsD2DTMFnsE5Pkwv8Rn+AXGmo2n9apdVW8EqZ6
 uX+8fSTJno7zsWSzUNDbKP/phMEgQ1no6Al26Y5QohHeuZvTzqB8ZYAKARYLpMJ7
 /zYrof2M2ERlBtH0Sh+vcZkAnCwWlIr8M3cGSIpvzOagupf5rH+2VDtqL6M7WPvz
 DpY9gk0fCBX6CTwSA7FlDbuhzs4NXwXrRoEqhed0flBsmn7QzhyuaSua2vaPVeRv
 kz9ODfs7x1z+3CGHFSRw/Hf6ChTjX/czQ5xFhsQIHD9z49fmAqGQrNd00UHp1IDm
 3L6jti8+9ThOfSK1I9aMg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797292297; d=shazbot.org;
 mf=PGFsZXhAc2hhemJvdC5vcmc+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:Qm1bpjf4MqzNVuRH8blNg/+JVe/zqy8S0Q4livVBRBWnTeM
 f7YZgA7mJryqouaVHdGE1m/gogue3rJs34rdp9zpdrw3+0I+NT9eu06gRL9Pm6we
 7wdNTDAloAyvzdXZmcQDb347u2KS+MsgGOykQ8czhRydCgyMfOHr08jUyRr9LaZF
 n6+omsZ+B3TXAEsjWY1PBJ6YWRFvysMbIcjXt7o6Xbp1RHhnOlSHQDLTEoXC4BJ9
 bQAFoyloimXpHH3IF3swINL0vBAhs/et+KK24vrDA6sD+TQhIokY8+nmgxwNeMkl
 xfHD5EdcOtq3MlQDdtV5VOTtNqysB+nvzZkYu5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=12;
 hn=cc,content-transfer-encoding,content-type,date,feedback-id,
 from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:2M4jgMed1mo+O9px5Nt8Z3Y97iDhFAtkYgnc79crXPM=:xpGMz99IZMVQgMfMxHdbj447Qsa23YjE0AA/g3jwA+E=;
X-ME-Sender: <xms:CIEga1NfT97gPD4oez0hVvJTl7V5dPbMVA4aODEEg9Rd-z3gXFt4ZA>
 <xme:CIEga9ceU3rvlpPm2voPevllyk6YjEUhikt7qZR0z4H4ouzMF5rjDA6nfFd2N18Qr
 8YH-SbdHc6PtHMWM84ZXDRibSGu8iWFbQE0K44XBaUOhSF3Z9bZfKo>
X-ME-Received: <xmr:CIEga2-1z70GCA43qqFfXX-SQlyNS5d41Y5Ch84tP-RHhcgvmK7q8T65Evgwog>
X-ME-Proxy-Cause: dmFkZTFyOSDrOIt+GDklh7PtAgRDiqptZn5phiS/Qfq9NrRFRBJArgMPx1DIyDeY6+6xxS
 eo4+a5IGlIBVIsgpt7hzxc2Bo9Tw9RtNPOWxmxw+qyMYjNYTqtATY2VdhdZk+/1rG3jsnZ
 LIKdJp68FOEyHAvGY4PDXA1ZSRQcXo+3h2UtH3UvDtIRDaDQJfcjjrl7F3QusAFLRzjmBw
 m/DcBsjztab/V5bX4MFlgrT9KqvAobAQbmtZL40dtxJ/Grr/pDKqRhgF1bXhuwvp63ppag
 UWQzy/at1BhJ7bonuD17loM/kkaKgk0xoFvTXd+LKyhdkjXk2md3TXZDwL7RBKzfqPgpQG
 /fkEOproT5avGDhgg8evEgJta0tQFbNf7NaUaR2cYi0FflY7c0GWX+EBg8aqe+H6v/6bHp
 bukhr+fZwHDNWkxBdJInQy4Fl4mSrujQbzJh9T//qggk/h9rSp2ATSgEe5zeBiBI5qzlb5
 fGOPOchaA92vv33gZZ1/5nrutiKU1+GZlrwqak/nTw68Ci/m3aWjfr9wYKudscoso/s59j
 1baummq/jYOfiM/HZm1cZgv1llX/2Bb8z3QQPjkddpjnIXfnyFEQV/P0mZI6LWH6q1Gj1+
 0rP/XxCedNuMvbV1oDIdSiNA0o+jUet3+VfO79LlUk2901l0w/hzGXeMVByg
X-ME-Proxy: <xmx:CIEga_F59PInkfR8d_4XpgpY5_B1QNn1jAG1kIgpnjGN9qBY9J19Rg>
 <xmx:CIEga4GnYHz_-pYH4-ld-uqwimwN_JcI-KHoNeJjiSPejBe883WKbg>
 <xmx:CIEgaz4J_7PZJK6U4mtW-nzVT23skUrhty2ZTAwtTDiXaSTN2A72oQ>
 <xmx:CIEgazGi8v6rYSuwkR_VMV19CvrTiDM2tPj4BHHGs5gC7fL6TyzgpA>
 <xmx:CYEga1GpW2JkcNURh8ig_9xaoBytOc_Pz1Es7qgClmCSW--43CtKT-vH>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 18:51:33 -0500 (EST)
Date: Mon, 14 Dec 2026 16:51:30 -0700
From: Alex Williamson <alex@shazbot.org>
To: Simon Song <xinmengs@nvidia.com>
Cc: <dakr@kernel.org>, <acourbot@nvidia.com>, <kvm@vger.kernel.org>,
 <rust-for-linux@vger.kernel.org>, <nova-gpu@lists.linux.dev>,
 <linux-pci@vger.kernel.org>, Zhi Wang <zhiw@nvidia.com>, <jgg@nvidia.com>,
 <yishaih@nvidia.com>, <skolothumtho@nvidia.com>, <kevin.tian@intel.com>,
 <airlied@gmail.com>, <simona@ffwll.ch>, <ojeda@kernel.org>,
 <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>, <gary@garyguo.net>,
 <bjorn3_gh@protonmail.com>, <lossin@kernel.org>, <a.hindborg@kernel.org>,
 <aliceryhl@google.com>, <tmgross@umich.edu>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <cjia@nvidia.com>, <smitra@nvidia.com>,
 <kjaju@nvidia.com>, <alkumar@nvidia.com>, <ankita@nvidia.com>,
 <aniketa@nvidia.com>, <kwankhede@nvidia.com>, <targupta@nvidia.com>,
 <linux-kernel@vger.kernel.org>, <zhiwang@kernel.org>, <boqun@kernel.org>,
 <daniel.almeida@collabora.com>, <tamird@kernel.org>, <work@onurozkan.dev>,
 <jgg@ziepe.ca>, <bhelgaas@google.com>, <kwilczynski@kernel.org>,
 <dri-devel@lists.freedesktop.org>, <peter@colberg.org>, "Liam R. Howlett"
 <liam@infradead.org>, <linux-mm@kvack.org>, Lorenzo Stoakes
 <ljs@kernel.org>, alex@shazbot.org
Subject: Re: [PATCH v6 2/7] rust: vfio: add common VFIO device handling
Message-ID: <20261214165130.233aa3fb@shazbot.org>
In-Reply-To: <20261210154611.2648364-3-xinmengs@nvidia.com>
References: <20261210154611.2648364-1-xinmengs@nvidia.com>
 <20261210154611.2648364-3-xinmengs@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 07:46:03 -0800
Simon Song <xinmengs@nvidia.com> wrote:

> From: Zhi Wang <zhiw@nvidia.com>
> 
> A VFIO PCI device contains a VFIO device. Expose that relationship in
> Rust so common device handling is independent of PCI resources.
> 
> Add vfio::DeviceBase, a C VFIO device structure followed by pointers to
> callback data, and vfio::Device, its alias for struct vfio_device. The
> data is registration data and data kept from the first successful open
> until the last close, which can borrow the former. Share reference
> counting and callback-data lifetime handling in vfio.
> 
> Signed-off-by: Zhi Wang <zhiw@nvidia.com>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> Signed-off-by: Simon Song <xinmengs@nvidia.com>
> ---
>  MAINTAINERS                     |   3 +
>  drivers/vfio/Kconfig            |   8 +
>  rust/bindings/bindings_helper.h |   2 +
>  rust/helpers/helpers.c          |   1 +
>  rust/helpers/vfio.c             |  12 ++
>  rust/kernel/lib.rs              |   2 +
>  rust/kernel/vfio.rs             | 362 ++++++++++++++++++++++++++++++++
>  7 files changed, 390 insertions(+)
>  create mode 100644 rust/helpers/vfio.c
>  create mode 100644 rust/kernel/vfio.rs

Acked-by: Alex Williamson <alex@shazbot.org>
