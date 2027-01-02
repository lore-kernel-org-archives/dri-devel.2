Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C50606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XqTL1A1N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A165610ECE9;
	Sat,  2 Jan 2027 10:57:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3706510ECDA
 for <dri-devel@lists.freedesktop.org>; Sat,  2 Jan 2027 10:57:11 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D1C7143C20;
 Sat,  2 Jan 2027 10:57:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05E11F000C4;
 Sat,  2 Jan 2027 10:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798887430;
 bh=RdBqf2oTLrwBtM/crk2m0mK1JlkN2+VVFgjOycvRUWg=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XqTL1A1N9ZkQAnp0KeMcBIv3tK1Cp+SinNNNaq3clFuQz0p0In4VxUQJtbk31/Bhu
 I+wr2zcF3Pzztu27JfQvQ9csbWeOBFiA3Bxj/RkWiEbTuZK1FqOGEsxH+82P1evttK
 TOK4egaF2J9nJRfXiKQQp7nb2U/QOL7PEIYgMOTnYliOXMVqankZY2gmA0ymZz/0DW
 oZx/MXb135VehvWNnUcUYKqVkNXMQvpTNNcP2R8xJsSlOebIavYLkCGSMvweeM8Zog
 3uWyK3LYS6NxqVUG97boxtmnZtq2n/Ro5KFH46Q6pzoTxY+K8fBy49Sr2HmuyQdEth
 At/f8WGxlnk2Q==
Message-ID: <sashiko-outbox-295335@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] staging: fbtft: fb_ra8875: use usleep_range()
 instead of udelay()
To: "Aditya Dhruva Bhaskara" <adityadhruva2003@gmail.com>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20270101185705.34878-3-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
 <20270101185705.34878-3-adityadhruva2003@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:57:10 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] staging: fbtft: fb_ra8875: missing Signed-off-by trailer
--

commit a8a879253a6c8b21dd854690195fef9c6bb7aa37
Author: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>

> staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required under the
Developer Certificate of Origin before the patch can be applied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101185705.3487=
8-2-adityadhruva2003@gmail.com?part=3D2
