Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C83F7606A680
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=imgtec.com header.i=@imgtec.com header.a=rsa-sha256 header.s=dk201812 header.b=LVcDTir1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3968010EFB2;
	Tue, 22 Dec 2026 12:19:37 +0000 (UTC)
Received: from mx08-00376f01.pphosted.com (mx08-00376f01.pphosted.com
 [91.207.212.86])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E098610E513;
 Tue, 22 Dec 2026 12:19:23 +0000 (UTC)
Received: from pps.filterd (m0168888.ppops.net [127.0.0.1])
 by mx08-00376f01.pphosted.com (8.18.1.12/8.18.1.12) with ESMTP id
 6BM7tjLp1858952; Tue, 22 Dec 2026 12:19:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=imgtec.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=dk201812; bh=w
 G9sLnYgV+ffpoQfjJgC+WFUgHXIjKTT6kmIirWbaRs=; b=LVcDTir1gqJKCmOqj
 flrviq6Vsz0cpASBGEVfaijsghcVsRdbdqTg9w9P0+4IEt6xT7QjHhjyuUNzAj1p
 94KhanSy6dKmlp9EmVaHA2a3DP1fg8HzyDkQ2upbLCi8a9qBqSJTqLjDhhhht+gJ
 Deo2FJfyUUnohfSFKoXJRUgGVsdK384s8vD3yVQCl9kYxDrNv4KtGK+IhycnzpMi
 VHou+hUeBDTjRDsOrLqVA1vkQK2MDSl5DH2drPcJh0K/UxOd2Lph3v8lo36NKM9u
 XO7LHjF/GZ+wuZ0Kk94la6NwbVcAz5RMl+OtKrHZ8/YbzJZzIPgcxs+end+fAL9a
 jfrMg==
Received: from hhmail01.hh.imgtec.org
 (83-244-153-141.cust-83.exponential-e.net [83.244.153.141])
 by mx08-00376f01.pphosted.com (PPS) with ESMTPS id 4jnh2wj0sp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT
 key_exchange=secp384r1); Tue, 22 Dec 2026 12:19:08 +0000 (GMT)
Received: from [127.0.1.1] (172.25.128.225) by HHMAIL01.hh.imgtec.org
 (10.100.10.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Tue, 22 Dec
 2026 12:19:04 +0000
From: Brajesh Gupta <brajesh.gupta@imgtec.com>
To: Alessio Belle <alessio.belle@imgtec.com>, Luigi Santivetti
 <luigi.santivetti@imgtec.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Paul Walmsley <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>,
 Alexandru Dadu <alexandru.dadu@imgtec.com>
CC: <linux-kernel@vger.kernel.org>, <imagination@lists.freedesktop.org>,
 <dri-devel@lists.freedesktop.org>, Matt Coster <opensource@mtcoster.net>
In-Reply-To: <20261221-b4-simplify-mips-pte-defs-v11-0-09670c55065e@imgtec.com>
References: <20261221-b4-simplify-mips-pte-defs-v11-0-09670c55065e@imgtec.com>
Subject: Re: [PATCH v11 0/4] drm/imagination: Clean up MIPS firmware interfaces
Message-ID: <179794194471.749137.13513683082213125180.b4-ty@b4>
Date: Tue, 22 Dec 2026 17:49:04 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: Mj5konKcdrRsPZaU9ahZv_TzCy6Cd5AS
X-Authority-Analysis: v=2.4 cv=KdNHIgYD c=1 sm=1 tr=0 ts=6b2a6abc cx=c_pps
 a=AKOq//PuzOIrVTIF9yBwbA==:117 a=AKOq//PuzOIrVTIF9yBwbA==:17
 a=HYrZrZQ_E1YA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=kQ-hrUj2-E3RCbRHssb7:22 a=qZQ2PDNLMSdLoqI-hfl9:22
 a=r_1tXGB3AAAA:8 a=nNCZruuGgsON-Y25DJoA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=t8nPyN_e6usw4ciXM-Pk:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX63f+rivXd9zi
 ZCJfFrWv6j31XKDmfzzVc/N6DyRvVEt5FwFN/p0IdIQ/ox+0gQgrVn3Ronum1XYB9YTueGanAZ/
 I/oGyPUfMzk6baBWmHmyRSPktZa2Y9gITR4F9IMYTzKpemWce6btyiKlWevY3pmw0GQioI24vVj
 oEyvzyhW0G3n5l2SrICSA8BFvsi3jKs1XRpOwAI3XCMwgOWacKRGAeC3R7h2RZC/Qx6gwz3dvb3
 M+rqgsUmtelnxWjbZlfYpZ5rlsHaq17WT3CTpOtRX2q4+QbXVygOWHu/C40nuPWeQNgFMmzXAVz
 BhbXXzuL0CzMAA/DAKzFhI4tiIgC+ofW92miyLSfxLm1ew+hpsZj8q10Dorp9UfyeHTd+RbHJh6
 eYHRiyHxZD1Swkler4OUibSNxC4f5ONkwRdqd4dWKSvEcPG7ZUpH6K8/q20Lw9soJhw37sPpCyu
 WK1GbBx8Fz/MTYC7PDQ==
X-Proofpoint-GUID: Mj5konKcdrRsPZaU9ahZv_TzCy6Cd5AS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzMiBTYWx0ZWRfX0E5/S72myDZi
 eqXfHgydjhRgp3oKexcw7aLxrQVSPwo2usuXXtN91W5U4dCbkMHopMym9ycLXOZu47ZSlkKVL9g
 yhyd5c+QOeDunxYUENLapDWH4Ume9u4=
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 16:23:28 +0200, Alexandru Dadu wrote:
> 1. Limits access to the MIPS firmware interface, keeping its state
>    within the relevant implementation.
> 2. Align MIPS firmware headers with the other processor headers and add
>    "_fw_" component to the headers filename.
> 3. Improved logging in error paths.
> 4. Simplify MIPS PTE definitions.
> 
> [...]

Applied to drm-misc-next, thanks!

[1/4] drm/imagination: Limit access to the MIPS firmware interface
      commit: e26d093338188215847bab6dcd826966e15e1aab
[2/4] drm/imagination: Make the MIPS firmware headers arch-independent
      commit: 47b2e0603e7cf1b4ba017b458d3bb62e364ded6c
[3/4] drm/imagination: Improve some logging in error paths
      commit: 13fb1cee62fc7610c174af87fe50c7526ad71427
[4/4] drm/imagination: Simplify MIPS PTE definitions
      commit: a5986f1885c3c30d2b923ed20bc0def730b0c4e4

Best regards,
-- 
Brajesh Gupta <brajesh.gupta@imgtec.com>


