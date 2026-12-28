Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCC0606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=noM7TIcH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1FA3710ED51;
	Mon, 28 Dec 2026 08:26:22 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFCC210EA6F
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 06:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Message-Id:Content-Type:
 MIME-Version:Date; bh=ieelJQ+oancHbWNuz3KMGSNFpv0AGuWBTIAsnGvNWP
 c=; b=noM7TIcHlHCCi4Ar8+nNfBise0/ADMbAS6rmsZUr3GkTYb46wkCZD0MSpk
 0u9xSQbLmFemYlP1JlWVT69PJrYaBHcOYyhUoBMhxhfnz5JPhM7bIq44ngjD2ufr
 M6n9V+9qly82IQd0+vNTq/gmSXJU0aQ28Ag9w5XFywThkByYY=
Received: from NUCI9.localdomain (unknown [])
 by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id
 _____wDnj6AABDJrPi71SA--.59651S2; 
 Mon, 28 Dec 2026 14:38:56 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Cc: ShioUmiusi <i@seaslug.moe>, Jiekai He <i@seaslug.moe>
Subject: Re: [PATCH 0/4] drm/panel: Novatek NT36523 support for Lenovo Y700
In-Reply-To: <02-drm-panel-cover-20261228@163.com>
References: <02-drm-panel-cover-20261228@163.com>
Message-Id: <retract2-02-drm-panel-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnj6AABDJrPi71SA--.59651S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUnCJmUUUUU
Date: Mon, 28 Dec 2026 14:38:57 +0800 (CST)
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AFobGsyBAGF6QAA3Z
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:14 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Please disregard the series that I sent earlier today under this subject.

It included patches authored by other developers which I forwarded without
their explicit consent. This was not appropriate. I withdraw the entire
series and ask that none of its patches be applied.

I will resubmit only my own patches separately.

I apologize for the noise.

River Zhou

