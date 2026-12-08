Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EBC606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 19:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzoKVu7B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87B8E10EB46;
	Tue,  8 Dec 2026 19:41:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F5AD10EB46
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 19:41:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4DECB42D78;
 Tue,  8 Dec 2026 19:41:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9781F0092B;
 Tue,  8 Dec 2026 19:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796758882;
 bh=C47hdxnvXaZdqgi8WUEBr69duBhnTCT2PaQjs4urCPo=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References;
 b=nzoKVu7BtMmvjidae/qKu3jVSlh98Hba1zZ1lR+ZjwMU47Ty0LcmreiqKTLQEo1eI
 42oltvLuwocYN2BW1gn9kYEaxFf8d8HY+g1rCGUkTFyd56/yOumgzRJXnXaVA2mOIw
 FDITUIDdA2/FEr8LCNhRhUNGg+L+lI/EwLgvwHHY7Vzwk5Fx0tswdBaGepPdXR9waU
 /ef9IxixmKP2WnVkqvUXFyhjwUnJ41/xzthNp3jVz3NOuyc1sYsFLVxQQXDS+A9whd
 LoIdEARNIL4sbK7z8ta4kQJh5B7AHqMhCVkLALRQ7l1lx9ZqD8lJ7gKK0yPIQ4BxJQ
 jVFoc1s86mQ5g==
Date: Tue, 8 Dec 2026 19:41:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Message-ID: <20261208194117.421d5440@jic23-hlaptop>
In-Reply-To: <20261206123843.1727988-6-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
 <20261206123843.1727988-6-mhonap@nvidia.com>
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 6 Dec 2026 18:08:39 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> A BAR of a CXL device can hold the HDM decoder registers as well as
> the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
> excluded range. Replace x_start and x_end with a struct range, or NULL
> for none.
Unless I'm missing something, without also parsing some indication of
there being potentially more than one range this gets us no where.

I'd combine this with patch 7 that passes a list. Otherwise it creates
churn for very little advantage.

> 
> No functional change.

There must be a blank line between last bit of text and tag blocks.
Not having one breaks the heuristics various tools use to avoid deciding
everything with a colon is a tag.

> Signed-off-by: Manish Honap <mhonap@nvidia.com>


