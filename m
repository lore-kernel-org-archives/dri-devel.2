Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6226D606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=fqwqf.xyz header.i=@fqwqf.xyz header.a=rsa-sha256 header.s=resend header.b=MPDlQqc6;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NtEjQ06h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 262AC10EAF4;
	Sat,  2 Jan 2027 10:50:13 +0000 (UTC)
X-Greylist: delayed 348 seconds by postgrey-1.36 at gabe;
 Fri, 01 Jan 2027 19:16:30 UTC
Received: from e234-56.smtp-out.ap-northeast-1.amazonses.com
 (e234-56.smtp-out.ap-northeast-1.amazonses.com [23.251.234.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB0E510E478
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 19:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=fqwqf.xyz; t=1798830639;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
 b=MPDlQqc6MD0dntF5lvFAd4hxzUNniyoIbgSCBZqxTZ2FTj51b3SAI0clxI0uo8nk
 1sv1uvGvmEjl/UR/0gNTOgpoa3YFvphm4TVbvhqi8omGjdu8zmwy3W8NYwt2QNo5IAl
 kpH/nkFI90y1zd0SfY6BlyxgfdWFqKFa2V05xW/k=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798830639;
 h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=MVl+DUsPWe02//m3qprPtnRPchAS7lkE4I+W9MIQM/c=;
 b=NtEjQ06hxOffJYJ1Re+kNYDNyEqN1TnzgeivODmB9nflLy9LUiYI3Qz+tRMOLkl3
 e8S8Wh7ZbdzqBcEmsRW48lPBwqfjx8bovtNI5eTtEUMRga6uNqldOHZdxyDXT0VH6h+
 Rr8B60NEwh7bzvaP5ugp+f9A0ERFzV1Im3z+Y46o=
In-Reply-To: <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-3-4605bb83dce9@gmail.com>
X-Mailer: git-send-email 2.53.0
From: Jizhou Tong <fqwqf@fqwqf.xyz>
To: Chia-I Wu <olvaffe@gmail.com>
Cc: sumit.garg@oss.qualcomm.com, andersson@kernel.org, 
 konradybcio@kernel.org, abelvesa@kernel.org, 
 robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com, 
 joro@8bytes.org, srini@kernel.org, ekansh.gupta@oss.qualcomm.com, 
 arnd@arndb.de, gregkh@linuxfoundation.org, 
 mathieu.poirier@linaro.org, linux-arm-msm@vger.kernel.org, 
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
 dri-devel@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 3/5] misc: fastrpc: skip remote heap with iommu
 passthrough
Message-ID: <010601a2d2a94960-0b77614e-59c6-45ce-957e-40a804347e1b-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Fri, 1 Jan 2027 19:10:39 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.6BGMgStFQE7EJYq5syaCRzdneEHVt/+DAaGDrqUmDs9QLO4/SllUBZ3fHvnZ8rcAX/3IjUyTRgi5JFZsWrikFHwlPJqCkqEMlxDFM4JXh+ycxH/J5Tudg5bGdz6h4331g1L1EFsGR8kuYNfGLsrxz4Nym4YXoPcZxeVkrHry4Zx21n8vEVLEjc7s+OCM8PU9:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2027.01.01-23.251.234.56
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chia-I,

I ran into a related case on a Surface Laptop 7 (Snapdragon X Plus).
I boot at EL2 with slbounce, and my local 7.4-based kernel attaches
to the DSPs started by qebspil. As in the X1 WoA overlay after
8ba94ea5c001, the ADSP remoteproc node has no iommus property.

qcom_scm_assign_mem() returned -EINVAL and the ADSP FastRPC channel
kept reopening. I counted 7,308 failures in five seconds. Removing
just the memory-region reference from the ADSP FastRPC node stopped
the loop. Both FastRPC channels bound and the built-in speakers
worked, but this leaves the static Audio PD without a heap.

With qcom,vmids present and no iommus, fastrpc_init_reserved_mem()
still takes the SCM path and never reaches the identity-domain
check in 3/5. Do you know how Linux can tell whether the ADSP can
safely access this heap after the firmware handoff?

I can test on the Surface.

Best regards,
Jizhou Tong
