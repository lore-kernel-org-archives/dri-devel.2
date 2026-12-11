Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68E760A2603
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8mJoS5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E04510EDFA;
	Fri, 11 Dec 2026 01:05:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 553DE10EDFA
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:05:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 80E546122A;
 Fri, 11 Dec 2026 01:05:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83ECC1F0092B;
 Fri, 11 Dec 2026 01:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796951106;
 bh=XPH58qhv8EV/enCauZGXKxmsxf99DYmH/2c+1e8MUdY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=j8mJoS5Tpno0vCMJN7Sd3AuNQ3gCWwrDs3wweoamd+I0SlGnsUXlz/jjngJik/zNR
 7dIh4A0Hb4H3l6kTS2SEnb8RFNUv6GJyLiOdfh7afHw8dhRI4cmXsP0VeVM6KhzRsU
 5BglIJpLL59KPfMqZ7ZyM1UEj3PjBvtfiQke8KM12yTO8w7vaEEGwl6FtPosEZsNOu
 LvDp1keRO4cJw63isud1kYlS3wCD/EQJF14Iah1P/nj4E64jmlcag/XMkEY4446GEM
 Aas82TKWAT717zS0YAgWI+QTrXKwM3N0HaGi/ptNRkMflvLCf2zvBc3EOAcl8bwrlc
 D9X0jFp9F1nvA==
From: Danilo Krummrich <dakr@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>
Cc: aliceryhl@google.com, airlied@gmail.com, simona@ffwll.ch,
 daniel.almeida@collabora.com, ojeda@kernel.org, boqun@kernel.org,
 gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
 a.hindborg@kernel.org, tmgross@umich.edu, tamird@kernel.org,
 acourbot@nvidia.com, work@onurozkan.dev, alvin.sun@linux.dev,
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] rust: drm: expose pinned registration data
Date: Fri, 11 Dec 2026 02:05:00 +0100
Message-ID: <20261211010500.2885136-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209161032.1613851-1-dakr@kernel.org>
References: <20261209161032.1613851-1-dakr@kernel.org>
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed,  9 Dec 2026 17:10:17 +0100, Danilo Krummrich wrote:
> [PATCH] rust: drm: expose pinned registration data

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] rust: drm: expose pinned registration data
      commit: 85ff7fba9a15

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
