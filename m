Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B8D606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 00:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q/I9oM82
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C1AF10F162;
	Fri, 18 Dec 2026 00:27:57 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CE47210EA50;
 Fri, 18 Dec 2026 00:27:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8713E401E2;
 Fri, 18 Dec 2026 00:27:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3571F00ACA;
 Fri, 18 Dec 2026 00:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797553670;
 bh=TLTv0d8gTf6kclub4Rzq8XZIywLH2WBBpTSaMWJ/sp8=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=Q/I9oM82Cfpix6LHGV7uZ1g2mzUGdHBW/FzB3gAKbdrtfEJlYstWIIr2unqGAoFiN
 EPpsSG9iKwfeKnupigpq9eYhkDKjQGhlLAbX1kJak5E43PQUZmXDGuOb1A2FdXnAJp
 7emthHwfiGvOLOTFtvQ0TIpcZg6jP8vfvPKbPm8elOzMhszjkYyz8q+wQRUjS8b1BT
 tzrunGRIdD+RijQ7aswMn2AguPrdvcFbiZJlUW6gwbbvP/qR5BQaGrYYvm+ioMRXqJ
 4nw+rG6lbUhnm52g351KuZnA7JnPlS1IEtidVsmrMROBbET60zbuFxYzqq2k/rRDKm
 n//Md2Awv5F8w==
Date: Thu, 17 Dec 2026 16:27:49 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>,
 <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, "Riana Tauro" <riana.tauro@intel.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas =?UTF-8?B?SGVsbHN0csO2bQ==?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 1/3] tools: ynl: apply display-hint to uint and sint
Message-ID: <20261217162749.3aaa221b@kernel.org>
In-Reply-To: <20261211195431.3860301-6-rodrigo.vivi@intel.com>
References: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
 <20261211195431.3860301-6-rodrigo.vivi@intel.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 14:54:33 -0500 Rodrigo Vivi wrote:
> The display-hint of an attribute is applied to the fixed width scalars
> when decoding, but not to the variable width uint and sint ones, which
> are still printed as plain integers. Encoding already accepts the
> formatted string for them.
> 
> Apply the display-hint to uint and sint too, so for instance an address
> with display-hint: hex is shown in hex.
> 
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  tools/net/ynl/pyynl/lib/ynl.py | 2 ++

patches to YNL itself need to go via networking trees, please

Could you split this out and post separately to netdev?
The series doesn't apply for us as is due to conflicts on the DRM
side so our CI couldn't gobble patch 1 up.
