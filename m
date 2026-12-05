Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D958606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  5 Dec 2026 19:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EEKy5k8V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9617F10E14A;
	Sat,  5 Dec 2026 19:13:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B126B10E14A;
 Sat,  5 Dec 2026 19:13:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7817F4478C;
 Sat,  5 Dec 2026 19:13:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C956D1F0092B;
 Sat,  5 Dec 2026 19:13:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796498012;
 bh=TahFpoHQQ8/2JgO7m4i8dnMuwf2g5ZQ1CIjnMb98zYc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=EEKy5k8VpAQ3i8BlT6c8PnwNMn3t45Sliq4OPJy8yH/L4t5yZl6uxUcCPmZTd793f
 irifzKFML7r/a6NhcuvH2WMG6NmTibR5+Pn1/7s/6ZkFlS6Y8ABx1clsXZ5jaXy26i
 KS4VNG9pngMB4PS9lPgwGHWAwRrj3VvZwwQa+drLp4JrJpQpKJ49reGnJdTTCmRPzw
 52RIf+WKsYSfafGaOMCbCLT95fYIzylp2vnslxext6nhQmHLM5ntjr4U7V4hEH/HYR
 ULq3s2BeX7MzaRIDC5g8WBdgnER3Y+46RGqpvjMFYnaN8A2vwTUunacCSHATD1fnli
 pwPfrS0LXd0MA==
From: Danilo Krummrich <dakr@kernel.org>
To: Risto Pajula <or.pajula@gmail.com>
Cc: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>,
 nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: (subset) [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions
Date: Sat,  5 Dec 2026 20:13:25 +0100
Message-ID: <20261205191325.8062-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260913201225.5975-1-or.pajula@gmail.com>
References: <20260913201225.5975-1-or.pajula@gmail.com>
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

On Sun, 13 Sep 2026 23:12:23 +0300, Risto Pajula wrote:
> [PATCH 0/2] drm/nouveau: fix GK107 VDPAU regressions

Applied, thanks!

  Branch: drm-misc-fixes
  Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git

[2/2] drm/nouveau/fifo: use global nonstall event on legacy FIFO
      commit: 45eaf328e2e7

      [ Fix code indentation. - Danilo ]

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for Linus's tree and should land in the next -rc release.
