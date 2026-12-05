Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0F7606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 22:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NdhUSYy5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BDA5D10E043;
	Sat,  5 Dec 2026 22:16:34 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 878C110E043;
 Sat,  5 Dec 2026 22:16:28 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 550BA446AF;
 Sat,  5 Dec 2026 22:16:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23AE31F0092B;
 Sat,  5 Dec 2026 22:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796508988;
 bh=Zk8+lo6OBqeQAkLnRrQ6Bi+FuLPixApf4/q2h1MCQQc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=NdhUSYy578jgs51DwyiV/wuEzaxHn4siFjKoxp+TOJlm1aev0ct/E6Jzb1C2Pc9G/
 W3A4gwWIIJ3VwwqXtNbgs0GDxVkn7gplhCXBGr5HEKndGvVC2TTma3cdB78V+b6e3G
 dqCYV1mbk8oxD1sal/jkGIjQTtZsUkL0b68zfosuM6682lZdFRMuAmvo6YSsTZoo9x
 w9bKyq8XA0g6VgEoBgOKiWuzG7wZBdps3jaCSFfpE4DMVA+5x1KDkbMyhAtJ+ZkiG1
 8XUFxD9m+f5NKql0LCf3XkFllAk+Nkrcm8uddkcHy2bKQuTg6aF4V6jHTPTdz4kvij
 ERPx12sVeEEIQ==
From: Danilo Krummrich <dakr@kernel.org>
To: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Danilo Krummrich <dakr@kernel.org>
Subject: Re: (subset) [PATCH 0/2] drm/nouveau: fix crash when DP link training
 fails
Date: Sat,  5 Dec 2026 23:16:20 +0100
Message-ID: <20261205221620.35564-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123101659.600247-1-frederic.mahe@cirad.fr>
References: <20261123101659.600247-1-frederic.mahe@cirad.fr>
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 11:16:57 +0100, Frédéric Mahé wrote:
> [PATCH 0/2] drm/nouveau: fix crash when DP link training fails

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[1/2] drm/nouveau/disp/nv50-: don't divide by zero when the DP link is not trained
      commit: 449c2357bad7

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
