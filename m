Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFEC606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=crusoe.ai header.i=@crusoe.ai header.a=rsa-sha256 header.s=google header.b=g2ZXqCdV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6CBBE10ECCF;
	Sat,  2 Jan 2027 10:52:10 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44EC410E1CC
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 22:30:45 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-56073bddeb9so81350971cf.0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 14:30:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=crusoe.ai; s=google; t=1798669845; x=1799274645; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
 b=g2ZXqCdV9P3TBDt8rSAyVuz8mw4J1Px19cCusO5ksZti1SvJGcBDABnhLRdzYsIFmO
 MkFSK/ZHzmEHyeVhMXIQOsmo+w/CIZd9PolEua4IrBr6Aocfvu0BJi14vmP+Tsps7zlB
 m4+eMgu6Dbet6UzciSJe/jX1G8Shg+mcONT3GCNEFyqjoGt8IHnbO8fme8jN40XrJHbE
 Ik8jSAlnGbtf8/ykgKTR8neeeIOlfpt5N/l9oqw0FOortwUZ8btGaqiwzCqWgkaiXsrQ
 Souvzta3onfWFNRTB3qvkihdqcjLuAXZfDrlHnCDLQTU7IX+agbymNPmMwYhFl1CnPf2
 ba/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798669845; x=1799274645;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C9AWPrZ5v9yvOMO1b3N8vrQTNbdkW+SKqIOjxaMpld8=;
 b=rq2lmkIX1DYJSmA/BeQjFsY2SZfv73QUPOduP/xhRbwEjmiZcD4Pp3obocpspJlwds
 Lhwq1QW4XEx11fOWHSV1+PhIpVXbqrXu4zqq9eiW6Z592GWE+yzZCgODNSJadscpSWY/
 EtU7juO7+VqPBG7dSO+XKL6YWf6hz0yvuG/nLgO2YwLF8jJCBXo01FFuoxE/ygwzTFDB
 4ZfHb60IxoTF0W1vwTNQuQq00g3g3pB3jIB8UtMDTr9s0AWM6z91gW8hejP7rQT3iX14
 gxhbE3UR2O2/cM4CFJEXXAi5/4hSkvKP0ATdDhVMGycr58WrCtWZszSPJe0J1sf+aZfF
 63og==
X-Forwarded-Encrypted: i=1;
 AL+hErF4ZqI9bJnVodfkULRkWgCs6mr8+FaJ1ohSPHVzpzpYfy0BmJzAVr+62VxETECjPwUyTfDwq4yKBsI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH1ondYr1HQDsWb/kvtpgMemfxmk2eH0ou+OlxSNaUEi3w8sP2V
 sf3e/j3YhnO3vNna6xKvZcYR+idSRitgRmtdP9JmZow7IQjPwvHAOfaot7vE0CMQGRo=
X-Gm-Gg: AZFdTZc2iTj624gZ/IwU0DDOHqXXiqiXh6bqRWN728swkYNlSrsqnp/jDlcVrC427sd
 tdwsFl7m2yFyXzlXWS80KQZaNceJ8r6UGnMYbdggUwV5pRnVm4brznPBS/RJCz8D5fU0+WbDgOP
 TvQDdkeSoExWhgCwyWhmkf6iQCpNKTi8T0wVeCamE4N5U2w+Q8qMV1/QXVRO7g2SowI/TqQ1buH
 vau4O2zsAmbAtIKsUNHxPIMi5FkCe5duah57aVR8kNxUt6uJ97vHaJSfAqQa8jSj84/FPS4r3DL
 Whd0uT7W2uuaL6d7K4SHgk8bxW1pxnOiXd3yPkWjuwlSQG/9yrKYrPb8RDSR1zjeDJgvfONGx6i
 w/ucdpx42xnl4Y/He0bacmmv2PMrk2rFEiY9EwWBNtq3Jd5GJdrlbpcpjy+ihE3p9D7GRX2oPo9
 mGAnhLLIbvsfV0sKucOaKon18UAVHnCpv+n4jr6F1mIupIzBtLZKzld2CTeXBz1OwhkGnot8irE
 QnDUj5asch15WCiODJp1Av3GI7odXplvZ4m7en52vmANUaM2hjY7T7PiU/9kCFMVppCQdakcg6D
 IuuxgnW3DIFosu3SDWbCaBP4aofzyHBoesu4NmJrwJFpr0Vgg/92pao2w7D3mBtDOEt0BTyiUWC
 hpNVM6+WwPgnyFnEaiyR+926jFiHBU/ARdhQCGWwbHYO4Yi2Q8LVNPIHTwe5sL5sKBB0jR9XOCQ
 ==
X-Received: by 2002:ac8:5fd4:0:b0:55d:31ac:d86f with SMTP id
 d75a77b69052e-5608c943a13mr412978121cf.13.1798669844770; 
 Wed, 30 Dec 2026 14:30:44 -0800 (PST)
Received: from MBP-Krishna-Iyer.civet-hops.ts.net
 (bras-vprn-ssvlon3939w-lp130-32-67-71-96-89.dsl.bell.ca. [67.71.96.89])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a6824a1sm274904391cf.23.2026.12.30.14.30.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 30 Dec 2026 14:30:44 -0800 (PST)
From: Krishna Iyer <kiyer@crusoe.ai>
To: jgg@ziepe.ca
Cc: Krishna Iyer <kiyer@crusoe.ai>, Robin Murphy <robin.murphy@arm.com>,
 Fred Griffoul <griffoul@gmail.com>,
 Guanghui Feng <guanghuifeng@linux.alibaba.com>,
 adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
 alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
 kevin.tian@intel.com, kvm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 oliver.yang@linux.alibaba.com, robh@kernel.org,
 shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
 suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
 wei.guo.simon@linux.alibaba.com, will@kernel.org, xlpang@linux.alibaba.com,
 Mostafa Saleh <smostafa@google.com>, sjpark@crusoe.ai, yshi@crusoe.ai,
 schakrawar@crusoe.ai
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Date: Wed, 30 Dec 2026 14:30:40 -0800
Message-ID: <20261230223040.13932-1-kiyer@crusoe.ai>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
References: <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <20261208194411.GZ1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> Guanghui, I forget your motivation, does Fred's approach help you too?

Not Guanghui, but we hit this in production, so here is our data.

We run GPU VMs (8x H200) under cloud-hypervisor with a legacy VFIO
type1 container. Guest RAM is ~1.9 TiB of 1G hugetlb, and each GPU's
256 GiB BAR2 is DMA mapped too. On VM teardown vfio_unmap_unpin()
walks all of it in PAGE_SIZE steps with iommu_iova_to_phys(), i.e.
262144 translations per 1G IOPTE.

I backported patches 01 and 24 to our 6.17-based kernel and timed each
vfio_unmap_unpin() call with function_graph, 4 teardown tests on each
kernel, same host and VM, Intel VT-d:

  mapping                    size        before    after
  guest RAM, node 0          977 GiB     35.4s     18.7s
  guest RAM, node 1          980 GiB     35.3s     18.7s
  GPU BAR2 (x8, each)        256 GiB     4.74s     0.34s
  total, all 95 calls                    108.9s    40.2s

With patches 01 and 24 applied, the time spent in vfio_unmap_unpin()
drops by 63% (108.9s -> 40.2s) per VM teardown.

The BARs have nothing to unpin, so they show the translation cost on
its own. What's left on the RAM side is 6.17 still unpinning one page
at a time in vfio_unpin_pages_remote(); Li Zhe's v6.18 series fixes
that part.

6.17 doesn't have generic_pt for VT-d, so for testing I added an
iova_to_phys_length op to intel-iommu that returns the size of the PTE
it finds. Patch 05 is not tested here.

On Fred's series: as posted it only covers iommufd, and we (like other
VMMs on the legacy container) go through type1. Whichever API you pick,
type1's vfio_unmap_unpin() needs converting too, and I'm happy to write
and test that.

For patches 01 and 24, backported to 6.17 and tested on VT-d:

Tested-by: Krishna Iyer <kiyer@crusoe.ai>

Thanks,
Krishna
