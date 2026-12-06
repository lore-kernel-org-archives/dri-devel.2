Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94871606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 17:11:36 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B4F2A10E3E7;
	Sun,  6 Dec 2026 17:11:35 +0000 (UTC)
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com
 [209.85.222.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3CC6D10E3CA
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 17:11:34 +0000 (UTC)
Received: by mail-ua1-f52.google.com with SMTP id
 a1e0cc1a2514c-996eeadfbeaso1466623241.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 09:11:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796577093; x=1797181893;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=E9aMibFwjCa9dR5f48pjb6BIfIFrW/sLIFyu3ahk1EI=;
 b=0v3zuiUqDi7FVwKpgnT2a4gCWLCAitEhtggznb457Qj7TcqBGSBcYb8/Vl8WUUa+SY
 Lo5NM6bMwkP3ucOGkZgmHzzQwHN1TWbcKqst6HjhQtVsQKTNKRMCjznDG1ngQJ9kwdew
 GVCyvFfpM1rlYdlrcrVgeX8NUk6KkK8AdUt9hNDpotnz+niehij8/PbYbb34UwKY1Mji
 Be6lgjpTVPXgy3PuAWAGe9d8qUnvw1YO8fuDhsUGX6aRZAikgMQQdW7ypgYm9EwIDjRw
 gp5bctFLZWK4sitknn+TJpP9alppOkrnr86CCPJo4ETS9ezcypdq0KNRXbD1b0pW+epH
 8jBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFl1+fVsBxWr8eZ9Eb8qTON6M0vVlbzUxkkfuSUTYCgQcXg/Dc4dm3QKlY9FNEvoOja0Nq6I11EuA4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGtI0k12C063SvhpHkkBdp4p2csEYzGuRei4p7dzIx89Roesk8D
 uw4aFAY11iLE6b8A+R7GZf+/LKRCFBy5vpRaw6ZVzw52ZgYku3qMMQ3yxkk5y7UB
X-Gm-Gg: AZFdTZeBtKi8J5XyWRhTaDX0K1F0izj06IdVFtzTMjxLpnl5/cmQJm/86Sc94YX3JrB
 Qr9NhadgcnSkGph5NzjrxLGlOUfbE0+nQMatwKOrC4AEaWm/V7/4bsv8E+1pRGTnXk/I45eu8xP
 +dOe9MFdvEX8tgQDpc7Jz0Z0lNbuLJ1X6tr5js4d3j/zTnoMAzopNNR2wf8rEPA2BYMXYRLV2S/
 Gah9ZGO8l0FtQd0VMYxhMXiLHPvHT8WkeQLc2zrc9dPAb2OJ8sTBJ38wwSqOfGbCZEui1C1xmpo
 F0862xKvMlGcDM5mPDCAAf5qrCqsOmxejiyY7S2TGO6/W+iOC2QaeyqUQ7dtqu4eQoPIJmnTyo/
 KYVKG+ojwMRbkESD4iZ7pTIUeqJHmoTJ36f512so2xzRmkfRtrrmfIOfy6tfUjLvQmOoMz7x7Qf
 wCjetkL/lQtQcG+ewMfaZImqFi6A9tnY2mq4XEZph/fsLfy1c0zskEYTIz0efurXHH/b1kktF5m
 +pq844e+mh6ABtaw70b166bH+Wdo4G0GBEIO8S3X6qTzCDUrm08ee/PEXlN387JhdWbP14iNztB
 HN9nlX57jIkuVLRzDLn7uwgEnbt+b4ugyG4p5SdZhIJniDZNDVXKtN0/MXljdJjhMA==
X-Received: by 2002:a05:6102:5794:b0:7bc:dd88:add with SMTP id
 ada2fe7eead31-7daec7a54a2mr7200715137.14.1796577093189; 
 Sun, 06 Dec 2026 09:11:33 -0800 (PST)
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com.
 [209.85.217.48]) by smtp.gmail.com with ESMTPSA id
 ada2fe7eead31-7dae97498c9sm4430157137.7.2026.12.06.09.11.33
 for <dri-devel@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 09:11:33 -0800 (PST)
Received: by mail-vs1-f48.google.com with SMTP id
 ada2fe7eead31-7d2bf046d7fso1428228137.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 09:11:33 -0800 (PST)
X-Forwarded-Encrypted: i=1;
 AL+hErHYVkCIbC0XSceJ20bFaFDXGlPFV+ZSdxb3PzNsIw1OS3xW3Bu88YdwetK09n3faIbGiM8Kjxaqp5k=@lists.freedesktop.org
X-Received: by 2002:a05:6122:179c:b0:5ea:c722:b3a with SMTP id
 71dfb90a1353d-5f01cfa71e6mr7880764e0c.7.1796576596615; Sun, 06 Dec 2026
 09:03:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
 <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-2-b672717c7fc9@nvidia.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 18:03:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
X-Gm-Features: Aa3M54okaRYTOYzVCrKLcRHtLjgZ1WFjwdlwXxYT1fu5-sIdY3J6jFlBUyf-FSA
Message-ID: <CAMuHMdXfNx2XwL6MMH_dgE4Eq_8kWMDr305Jyy7SKa=hBiCgSg@mail.gmail.com>
Subject: Re: [PATCH RFC 02/16] dma-shared-buf: Add struct dma_shared_buf
To: Alistair Popple <apopple@nvidia.com>
Cc: Karol Wachowski <karol.wachowski@linux.intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
 Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alex Williamson <alex@shazbot.org>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 intel-xe@lists.freedesktop.org, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
 Dongwon Kim <dongwon.kim@intel.com>, Felix Kuehling <felix.kuehling@amd.com>,
 jhubbard@nvidia.com, Karl Mehltretter <kmehltretter@gmail.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alistair,

On Tue, 1 Dec 2026 at 08:08, Alistair Popple <apopple@nvidia.com> wrote:
> Currently the sg_table is used by dma-buf exporters to describe the
> range of physical addresses to map to the DMA API. This is then passed
> directly back to importers.
>
> This is problematic for a number of reasons. It exposes exporter side
> information to importers and doesn't have the capability to describe
> memory that isn't backed by struct page which is what MMIO such as PCI
> BAR needs.
>
> Add the dma-shared-buf as a library to handle this. A new type to
> replace the exporter's sg_table, struct dma_shared_buf, is added
> to describe a range of physical regions for mapping by the library.
> dma_shared_buf_map() can then be used to map this for a particular
> device.
>
> The mapping function handles either direct P2P mappings using the PCI
> peer-to-peer core if a p2pdma provider is listed, or system memory
> otherwise. This allows dma-buf exporters to use common logic to
> create mappings instead of open-coding it which is hard to get right,
> especially for P2P cases with complex routing and IOMMU requirements.
>
> This is kept in a file of its own as none of it depends on a DMA-buf and
> it could be a library elsewhere.
>
> Signed-off-by: Alistair Popple <apopple@nvidia.com>

Thanks for your patch!

> +/**
> + * struct dma_addr_list - Memory as a list of ranges of a device's DMA address
> + *                        space
> + * @size: Sum of the range lengths
> + * @nr_ranges: Number of entries in @ranges
> + * @priv: For the owner of the list, which is whoever called
> + *        dma_shared_buf_map() or built the list itself
> + * @state: IOVA state when the list was linked into a single IOVA
> + * @attrs: The DMA attributes the list was mapped with
> + * @bus_addr: True when @ranges are PCI bus addresses, which needed no mapping
> + * @ranges: The DMA addresses covering the memory in order. For a mapped
> + *          dma_shared_buf that is one entry per range of it, or a single
> + *          entry when it was linked into one IOVA.
> + *
> + * Returned by dma_shared_buf_map() and released by dma_shared_buf_unmap(),
> + * which is all @state, @attrs and @bus_addr are for. Anyone the owner hands
> + * the list to reads @size, @nr_ranges and @ranges and nothing else.
> + */
> +struct dma_addr_list {
> +       size_t size;
> +       unsigned int nr_ranges;
> +       void *priv;
> +       struct dma_iova_state state;
> +       unsigned long attrs;
> +       bool bus_addr;
> +       struct dma_addr_range ranges[] __counted_by(nr_ranges);
> +};

Please keep nr_ranges and bus_addr together, to reduce holes.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
