Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A962606A334
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YX1fbN7z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C2FD410E84F;
	Mon, 14 Dec 2026 20:09:30 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1027410E830;
 Mon, 14 Dec 2026 20:09:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id C300043B97;
 Mon, 14 Dec 2026 20:09:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC051F00936;
 Mon, 14 Dec 2026 20:09:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797278963;
 bh=Z8jrHcpcr9w3dXZN3M2J8tVNogKItiF3G3Rz37gaeX4=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=YX1fbN7zvOFHyLZ4FkeHt+FjLBt/45KwE1tvC784Xj6/dgkM6Q9tvKsf9JZBR82SJ
 KJ4nLSDEAJ373v0lUBDctYhQGROH3fVzVwjDqYMmJnRD6QLNuJBiTNKo6BFWtF8Q5V
 yh0Texm6FsuSio1LkwGEZsQ9FIR/cZ2x0mK88qMCc6/h9NBTCsiOuR5ElO3gu3J+TQ
 Evnqb1BidRnZ+U1f1a4TKpRlWXWJ4rcC1aOF3uj3WFuNhYfAc+3Oxei7oMYGJlhEXh
 agWsjgsR38FOHqeTcknQ2TZz5FOU2e4zKPZdaYj46+X7Pbc7lDAS8P3aUOpgpfwCV1
 DHemzc8mdNj+A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, krishnaiah.bommu@intel.com,
 tejas.upadhyay@intel.com, rodrigo.vivi@intel.com,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
 Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] drm/xe/oa: Zero OA buffer at allocation
Date: Mon, 14 Dec 2026 15:09:05 -0500
Message-ID: <2026-12-14-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214-xeoa-612-v1-1-11b5fe7b3906@certik.com>
References: <20261214-xeoa-612-v1-1-11b5fe7b3906@certik.com>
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
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> ttm_bo_type_kernel BOs are not guaranteed to be zeroed on allocation and
> may contain data from previously freed pages. Since the OA buffer is
> mmap'able by userspace, this can expose stale kernel memory contents.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
