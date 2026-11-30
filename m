Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589FF606A32D
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 17:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsS1nZ7g
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9430489CCE;
	Mon, 30 Nov 2026 17:07:05 +0000 (UTC)
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A2F5F89CCE
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 17:06:59 +0000 (UTC)
Received: by mail-oo2-f0.google.com with SMTP id
 006d021491bc7-71af372c22cso2621849eaf.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:06:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796058419; x=1796663219; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9XVs00YtsDL/xvvtyx1d6WholkyrmET09ZkT5eewHQQ=;
 b=wsS1nZ7gTSEermITa9+Jp38Kyn89nBIu+iYNs4qsa/+VQegT48LABKwbkm6RwCf+bu
 2qw775MZgMP0JnTvJWtGvkFZ14/1y0hDSq5iKGB+VgIOmtXSdgz/Ja7dz9mkVuU3isTJ
 z6SB2/N1zVm25pw/B6jgf37KRfQqWmjyrGppdwo5Kug4LTIuKryrfp09x9Hel0VTWN/7
 cPMxCtcG+EPDE6hWpeEdNNR08W9OXIjIsTMnFpXqqffPDpd/lsPSwceM+UEFLppeVYC0
 nB3+AwtLspPhEG19FRI2Ybeaq/vgocDHD0XBEI8KeOHQUKA9SJE8O6FUeh/0hZAR47Y2
 EdLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796058419; x=1796663219;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:subject:references:cc:to:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9XVs00YtsDL/xvvtyx1d6WholkyrmET09ZkT5eewHQQ=;
 b=VJlROztFUEnPE1RUty4sovprR5Un2YGRIL1zFl8txqqJ5eY+IwoZMH1UfWKaND+S1p
 g1QkL3A6HyIdwNPFEF2RlbD0Ds2WSbPuv3zxkZXDzP5RRaeqFnoD2Kq5xOdQ91wmmWf9
 US30uhjtL53bX5Ee5rWOIGLRDUqGou+iW65POxYeHSPcND2DhrNe8plG+7Jt9rP9yHyr
 BpHXa37yAX8uNu31J3IlZbJGzvCF9renjSvtxzX28OgVkWZpiQruehU21yhq01UtbXr6
 V8+YcDcZfmEAr9Gsgk4fgJ4dtvN+aElQ9Jdo124/ud4eQ85zGLKp+Q7h+nbA42hIynkV
 KvWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFHnYq2xpNZDGv+LIJ9O3vG+2nPkXoHHScI5B/3P3AnYukQITu7IIV+WzNS+i9vh53vvFQJUGSDyUE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+rGXKv75CXvBx5sTcuMmrqKP9/dcu9eyr6s2T+KhPx41B6u9Dn
 ACm5j5PK8c13lSNGa4P7nCKCFqny2GMq1n1EWEKt6l1jZ9rFLh0p5iZF
X-Gm-Gg: AZFdTZd+jUDXNde8E0NE6J5vxs5xI9SxKHCr7FBmXV3C8/IXtxsdwA+R2nGAij+7vfs
 2sh98pJGQRZAW4bYBXm6h2X9Iox/aoIO3FV6zRYDP8j/K1aRvZbePmlRc0QKeVCP90WodjZGB51
 vaszVSY69kb9/KHrKFl4L7IfjLBuYC0CPa6FYxEYey0sxT5Bfznds6WkN4nxlYzuTNhEnpxEWSj
 7NduB+LG6u8elvWxGf2bgse4VDjXEvIZnP3L9M7xzhx5E9umvlb5ECK9FnSbsuh1ItfD+U9CBXi
 twOKorrjVrB3t0QrD28d3QFubqNUMrjNCWSJaOYdTzjBhC6xhAipGwekdxrgxmajR/BW1L5S95x
 l7vwFLHT7GE3puGiPCCWUHkfl8gfbKYeLN+kh0ljaS2xPgEQ1Xq8mnFuDIPOZfqxMW5vZmVD3Ft
 CWdb7MTtExcweZONU3XlYbGh9J+uHZNxbeBIGsP8rmLpwcBn0U74rmHBFU7KsCSf9YUrUQzul0I
 48uOJYTqwGoJYU4hRrlnFRzuYxgjRWFrfJ4fqgZneECCd2AVfP84GZDQV+Ywt2XDhBw/81E5yc0
 xP7vu69NaM3kmzxpVRs9kn3DyNf3xdnxnnUVGCejbGfkUuGEve4GDF3sVNSF6m3yJwIgbfP4ctR
 lZXRbpGj/t+rUZr06wUo=
X-Received: by 2002:a05:6820:3407:10b0:71a:f1f3:559c with SMTP id
 006d021491bc7-71b395bbc8dmr18091484eaf.82.1796058418649; 
 Mon, 30 Nov 2026 09:06:58 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net.
 [64.207.253.118]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b380c6815sm22789430eaf.12.2026.11.30.09.06.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:06:57 -0800 (PST)
Message-ID: <961d2251-8fcb-4421-ba5a-214338d19bf8@gmail.com>
Date: Mon, 30 Nov 2026 11:06:56 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: lewis@retsim.com
Cc: alessio.belle@imgtec.com, dri-devel@lists.freedesktop.org,
 imagination@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 luigi.santivetti@imgtec.com, ryanbrue.dev@gmail.com
References: <010101a211d069dd-d7d74cfe-9be6-48c0-a9ac-df04d73fa3ed-000000@us-west-2.amazonses.com>
Subject: Re: [PATCH 0/2] drm/imagination: fix teardown use-after-free after
 removal
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <010101a211d069dd-d7d74cfe-9be6-48c0-a9ac-df04d73fa3ed-000000@us-west-2.amazonses.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lewis,

On Wed, 25 Nov 2026 08:26:44 +0000, Lewis Lakerink wrote:
 > Overlap with pending work:
 > Ryan Brue's unmerged system-suspend series ("[PATCH v3 0/4]
 > drm/imagination: fix system suspend, and the callback design underneath
 > it") also moves pvr_watchdog_fini() and drm_dev_unplug() (guarded by
 > !pvr_dev->lost) earlier in pvr_remove() (patches 2/4 and 3/4).

Thanks for this! I hit the postclose case on the same SoC (MT8173, 
GX6250) a couple of days ago. After the device was lost and then unbound 
and rebound while KWin still had the file open, closing it oopsed in 
pvr_vm_unmap_obj(), via postclose -> pvr_destroy_vm_contexts_for_file() 
-> pvr_vm_context_put() -> pvr_fw_object_destroy() -> 
pvr_meta_vm_unmap(). That kernel already had my v4 applied, which 
unplugs first in pvr_remove(), so unplugging earlier is not enough on 
its own - the drm_dev_enter() guard in postclose is the part that covers it.

I've now run your two patches on that board (v7.4-rc4 plus the board 
patches, lockdep on, and a local debug hook that marks the device lost 
from the watchdog). With glmark2 and KWin holding the device open, I 
unbound and rebound the GPU, then closed both:

- without your series, the close oopses in pvr_vm_unmap_obj() as above.
   with a device loss first, it crashes earlier, when pvr_remove() calls
   drm_dev_unplug() a second time;
- with your series, neither crashes, in both cases, and the GPU works
   after the rebind.

pvr_remove() still warns about objects that are alive at teardown 
(pvr_drv.c:1529, pvr_fw.c:1023, drm_mm_takedown(), pvr_context.c:549), 
as before. I don't think your series claims to change that.

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com>

On the overlap: v4 is not posted yet. It and your series conflict in 
pvr_remove() whichever goes first, as you expected. I'm happy to rebase 
v4 onto yours if the maintainers would rather take yours first.

Best regards,
Ryan Brue

