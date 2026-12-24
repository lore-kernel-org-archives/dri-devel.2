Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EF0606A682
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 08:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U94cbUlh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8D94310EAE3;
	Thu, 24 Dec 2026 08:46:22 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5774010E869
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 08:46:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798101975;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
 b=U94cbUlh4D868rNKDy4jySCq6a94AqNQ5vx9npa4SDMi+Q+TgPa01irUHRQOrAcq0Q9+7N
 1xXMvbldCRZEb08h8JFghebWx5QuOWMWB7Y4jnrOVHyoarMJovruLGkKAWxBstgGVE3DGV
 v8XEOfUeWfdpK4mYtuKx7DpxaKXSWYs=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-8AQi3qnoMVaSJKotiFU2Vw-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: 8AQi3qnoMVaSJKotiFU2Vw-1
X-Mimecast-MFC-AGG-ID: 8AQi3qnoMVaSJKotiFU2Vw_1798101972
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4b764ffc014so22067155e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798101971; x=1798706771;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
 b=a5/aahoSNQxxXkESf2MJ1EDDhuqkrrq218+7RCiGfp5kZcPZ/i8GSr1XJ82Bnj/kgp
 sheqB6dU3Sq2IPNZECy8Ct9/wrUzHWmM6HVU4s8UTZMebvxlv0QcWjBL7IrV5tcV6JY5
 w8Itx8kn824Dk993O93ZNKKcfGI8Lu7n1O51gZkGz5Gu+mEpPfAPSrvQ8t2J9DuqIlSl
 ZkFsWWVgXhlUNR98LCHrB2e+tP4Pkx+pob4i0Nebob3WCac9XX9TJqcGG1wv0vrhASio
 sPd6Pj1A9enfNq4U7ZDTHA+g1/SAze55Js3diwafVNV/aosAxbyWpyrJxBWofK8b7crL
 60MQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFJPNtZFExZZPMygAkcBszwf54DV+TvAY/v5lL5opYqcegV/iPGrcIuRKxlICp37oOkCXOgv3tBwlQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGZrv7+U8fFJ8fNOfAm2+P3RfVzPu8XrsoHbR1CQ1D1GgPBNTp1
 ICiz9Es8a/jbup0SZrXqd6G1sPvrgQ71xiA6amqsJ4167RXNQqc8eN5+EA65zV6ih9+XQWlmwRK
 Xjp3mdOl/BS/FtfVrDw/SLm0EvavP9Qcx4+MzX0yArUONlvuCj4cUx9/55u/UuR+CKf++gw==
X-Gm-Gg: AZFdTZeJ5eJ4Whl2ARaskirZS/imz5iVymmBwq/cbo4Qza1uvusyjCoiWstDOMm1YLw
 2XQCeB4LiHxgPEKeOUmEIdtpNfv8kMstVtV4bIsBrz5FtYevv8EukJbqiNdlSmPCe5cTm8zfAzW
 xAj802SnRjr4aBobHUQNJZmQxHUYqY2dfwqOInzGp7nGmBxyMZys7iUdjJwJ19CRBz6X4XlnBOh
 Jf24nyBsA7sau+46QUl0GJbyvzGKWD50/qUI0cKA0vSeuWcBzp2LI/pEnhyRtMuekh2FnCFJsoS
 fVi5lBE0mMrzK+Rc4hYbp0FOmMsQpIsZXiQsgy5aXPZt1QdqHmumsvZt+XV4lpIOnY4ogm6qFc8
 5LZaMmGTmztjjIEj5sbRUi1FYb1MwUwEGAKdVnC9yXOiIUcDR9My5og==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bdcf8b07cemr146675665e9.20.1798101971370; 
 Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id
 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907; 
 Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
 Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jean-Philippe Brucker <jpb@kernel.org>,
 Sumit Semwal <sumits@kernel.org>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gx9eR4aZdCZ_cEroAi8hg7jJHsrMj2OzlI_yZMIsoXY_1798101972
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
