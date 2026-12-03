Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B81606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=N/1Zu8aV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6856711281C;
	Thu,  3 Dec 2026 15:40:19 +0000 (UTC)
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA2BC11281C
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 15:40:13 +0000 (UTC)
Received: by mail-dl1-f41.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso423151c88.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 07:40:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ziepe.ca; s=google; t=1796312413; x=1796917213; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
 b=N/1Zu8aVGMlr+gCQ4C9OTt3RzkyMx0gIFrKmsFWqgkKzlPKVjgkxzou2AoxPvpuYUh
 3mh6tFm/rRZkD3jzT+N2Sv5UetrO7HYwRSGZ/ZwZqxoKAsEgZ4uJCrhXprfmPjk9dTC2
 uwv2apPOdecyTf2m35dXoepntJHbDHNPG1ramNPc3L2CxjFILjPuNzcL11AoxTPCuZ7c
 L4DGvO736QM5vPZd7QOwmPChao5LdKWKAyeLZbHnxy6r6ZXUZyK9WgsZTI2/7Ni6dUy9
 QImOaTFHuBWTqbL5CGL7OCzI/+IS9n11jwiKAL7JqMSrIOF/GAZCYhpIXOy37aYEIk+J
 RBZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796312413; x=1796917213;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g+WrmRiFjAKh0JthA3PXbSOZFW7rIP3BSqvUFe3FgM4=;
 b=BivPecAkzlUxgYKfiskaNUxxi+naLKb6DLQLTZhyAk/Kp0wGyS2djZvFZ9F2jjoY1p
 MAjAgcAZ1vHAiSggnGkPPOShHaFxVcRnI8YPzR3j/pBdXKja7cFv1PrP15TU377fLiPl
 uBWapPCVdsHX81Gs2t/Ji0JHS0zzejmq8WQx43Bgn0GA9UEZU7h6LQcfIGpuws8LNCHV
 lBYpPXlSFOPkR5zZuYpwAD8EQvTD73zt2Z3mrBd8vvyMPu/gf1pFXExy60z/YPSBq5HO
 N6d/SziZHegCRI0N4bIRaOfHVw44kEus9/JKhYaDIchqOvZz4ggu+UrCGtFc9NvvJUCN
 hhjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHt1lpUBRjBVuXBUg7xZnod4VuiyjrRzIAk+uUTltO1ALJ7v8YT1qluSRStZ8cmTQxa3D5URVRDlq8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8g+6f9ApejejIB7cgqq07xdAzo/y59H4QK0WAXx2s+lQj5gTfu
 lzP4JzE4D3b9aT91AffyXLdru7HGfDJgkUpXtv32RKSEFil/qDE4uSxtESeuRXR3T+I=
X-Gm-Gg: AZFdTZc5im34ZT88Qs8XtfSbo9kYi9aZM6s5OaBDdaRQMxd67Xo+Nou1v1DEqtcwL9b
 TRqW7oOsw2S1Tg35givynygm9f4+7FbNhJKSCm9V0fJ4Y1WwCzJYSYyMhSoS+JuBXWXxgILJfnh
 N9E/uNCs8sktdK3195PBDiVJNNpXeJszwb5gXLeqbrKRTUMYdH92UVXEIjzIL2lbO1ntN7exHPC
 GQO39WCYk+8BtZbzdz+SWmoUOJzjUjE93GHSm7vDX7tnujfSzsqIzNnLoFeOt5AIDcJIR6++WBk
 9Jtkf73Gjqk/e7XcOxX3APOI86F5GclshgOc0W9PFbxFNZW1D/bIqawij9uytWVMnP/cxB1YbSn
 9ji1D41s4f0TXI6WthEvbof6Dg3A661O5aMyh9NKqNFbDbAvKr1oWqXmq6Dn9DPuOAGROoTQvjv
 r6AnwCrBGKLLpWSdswv/V5Trx6Gcn1M8cBw+xc1MpGudYpER2cMI2EyExdWscb01+U0fzbXN9TB
 PyT2Wjs2icWqGWmhPhNXDXIfkAh3JvT/nU6l8m/Su08iicLtXmL029H5u/0SJrL0L2/dJiBFDK1
 29Q=
X-Received: by 2002:a05:701a:cc88:20b0:13e:5a50:1e17 with SMTP id
 a92af1059eb24-1b556823ad5mr42325146c88.3.1796312412690; 
 Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from ziepe.ca ([140.209.225.78]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55682d301sm106608064c88.10.2026.12.03.07.40.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 07:40:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
 (envelope-from <jgg@ziepe.ca>) id 1xZ8up-00000006liy-1Iqj;
 Thu, 03 Dec 2026 11:40:11 -0400
Date: Thu, 3 Dec 2026 11:40:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, linux-coco@lists.linux.dev,
 Andrew Morton <akpm@linux-foundation.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
 Joerg Roedel <joro@8bytes.org>, Marc Zyngier <maz@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Steven Price <steven.price@arm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Will Deacon <will@kernel.org>,
 "T.J. Mercier" <tjmercier@google.com>,
 Madhavan Srinivasan <maddy@linux.ibm.com>,
 Heiko Carstens <hca@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 Kiryl Shutsemau <kas@kernel.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
 dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
 linaro-mm-sig@lists.linaro.org,
 linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 15/23] dma-contiguous: Derive shared alignment from
 DMA attributes
Message-ID: <20261203154011.GB1074888@ziepe.ca>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <CGME20261202095833eucas1p2ce446fc9ff49bb38124133a1604e4e2d@eucas1p2.samsung.com>
 <20261202095446.2029567-16-aneesh.kumar@kernel.org>
 <c70f20e8-ae51-490f-b85a-03dc73acb930@samsung.com>
 <yq5acxri2z11.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <yq5acxri2z11.fsf@kernel.org>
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 08:26:42PM +0530, Aneesh Kumar K.V wrote:

> Rather than passing an explicit alignment value through the call chain,
> I thought it was clearer to pass the DMA attribute and derive the
> required alignment where we check the CMA limit.

I think that is broadly right, but you should not be seperating the
cc_make_shared() from the allocator, if the attrs is pushed down then
the actual allocator function eventually called should be a shared
version that returns shared memory.

And then of course that ultimate allocator function will do all the
alignment adjustments internally.

That is a much better justification for passing attrs further through
the API, IMHO, because it is about calling the right kind of
*alloctor* not applying some weird alignment adjustment.

Jason
