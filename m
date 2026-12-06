Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD98606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7K5s1oN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D93C10E3DD;
	Sun,  6 Dec 2026 21:24:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2989510E35C;
 Sun,  6 Dec 2026 21:24:25 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 4EDA260E88;
 Sun,  6 Dec 2026 21:24:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24BD41F00A14;
 Sun,  6 Dec 2026 21:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796592264;
 bh=fl/e59+sJGQaaEqZDUDmTZ1treMZtfSik3BlnJ5uifE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=c7K5s1oN9h8ZTTMJff96CtroBQ5zPRg4MxPJa4KOEiyzuzUohOTOR3+DBsdqCwNm1
 yG3UTh/lmTLbE2jiZ3KBUoKghNN3wWBFLdmzOO5W65QyahcMd+YCPpWQX6X2LqlyXh
 34cUutmjpgr5uQwL2epxIuNmRINFbOIlLq9o1QrEqY/wkqEM4edhyLf9qpaGWpSGdw
 HjgFg8dCrvJwnj+BHcI2/Ed+9b1XUu2oMhCZ3d7e5B1EioMgXjRXX3seM7oIsG2L7y
 Kh3pFPWwfoee9FXMaYSysbCkWAwucVDFewTl3UAXDjjy6vVmRmGpvPvx/Sd4fngzbt
 A8ChkB8fkc2IA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>,
 dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] drm/pagemap: Fix folio allocation fallback and
 use-after-put
Date: Sun,  6 Dec 2026 16:24:01 -0500
Message-ID: <2026-12-06-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-drm-pagemap-618-v1-1-0a898655ff8f@certik.com>
References: <20261205-drm-pagemap-618-v1-1-0a898655ff8f@certik.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> 2. In the free_pages error path, order was computed via
>    folio_order(page_folio(page)) *after* put_page(page) had already
>    dropped the reference, resulting in a use-after-free/put when that
>    was the last reference on the page. Compute order before releasing
>    the page.

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
