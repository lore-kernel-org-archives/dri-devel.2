Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186F3606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 12:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBLR3WoI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78AC310E94F;
	Fri,  4 Dec 2026 12:34:35 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6229E10E7FD
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 12:34:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1256941A5F;
 Fri,  4 Dec 2026 12:34:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBFC81F000C2;
 Fri,  4 Dec 2026 12:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796387669;
 bh=NVuNC581LCBpNdHEh3tLOMXvy4glbkngHWhDBPYoX0w=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=cBLR3WoIlFMNWefWd9R9Q89h1xO0Lad4xg+ZTKb1gvs4kQuAzaDoPl3oGdiMgduC9
 5dWQGuF+rysFmqgSt4Nf5XygYO7ZriZ87a0nP78Uka+TUR9BvIWQYGfLQrBUEmgflq
 0WlO7EiVdRW1RqhwMgCiunw98p6rRb2cXbW1ocSFptdPWO0Hh8ZTFDcT9T0mkJpLho
 v8+eRJmu5by9JYTBPTeI35hMvrNkY4+/zJwlUWPbiMjKR08KFgk+Zu1aJACjG6AKzq
 m3F9nttIMAsH44r5qrIHx9I3H+vOqHxSS2HUZMslxYur+mzOHDzxUQ/HkU1d7eWZ15
 sH7oQsg4Af4QQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Gary Guo <gary@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, Gary Guo <gary@garyguo.net>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
Date: Fri,  4 Dec 2026 13:34:24 +0100
Message-ID: <20261204123424.3195612-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 13:07:45 +0000, Gary Guo wrote:
> [PATCH] gpu: nova-core: migrate to `kernel::num::casts`

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: migrate to `kernel::num::casts`
      commit: 5c731ac3cd30

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
