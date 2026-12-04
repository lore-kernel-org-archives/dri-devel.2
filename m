Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508AD606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dgTxompA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A87A51127CF;
	Fri,  4 Dec 2026 06:14:21 +0000 (UTC)
Received: from mta0.migadu.com (out-61.mta0.migadu.com [91.218.175.61])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A66EF1127E7
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 06:14:14 +0000 (UTC)
X-Envelope-To: dri-devel@lists.freedesktop.org
DKIM-Signature: a=rsa-sha256; bh=G8aDE+RwJCmm6kGmtHENWakIwKJaDEyt8L48H1Bjd5U=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796364851; v=1; x=1796969651;
 b=dgTxompA28W1q5cRu8Yn8USAng3j9dj2edmub0yN24wyXRSuPE5yLXHyKDPJoXSHNt91U6lS
 hMdZYgcUXzAYaeC3rV+pZRj9x0kEKVtuArxGgMzRlPU6UwYNLxGIDfdm5iH36YuEJP7mbCl3zVI
 nsvBAdG/Rk+oNkZNCr/P2VgM=
X-Envelope-To: dri-devel@lists.freedesktop.org
Received: by smtp.migadu.com with ESMTPS id e3105e3498039673;
 Fri, 04 Dec 2026 06:14:11 +0000
X-Mizu-Trace-ID: e3105e3498039673
X-Migadu-Flow: FLOW_OUT
Date: Fri, 4 Dec 2026 14:14:02 +0800
From: Mengmeng Zhao <mengmeng.zhao@linux.dev>
To: sashiko-bot@kernel.org
Cc: Nitesh Shetty <nj.shetty@samsung.com>, dri-devel@lists.freedesktop.org,
 nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, tytso@mit.edu,
 media-ci@linuxtv.org
Subject: Re: [RFC PATCH v3 09/13] iomap: don't ask for a buffered fallback
 for dma-buf iterators
Message-ID: <20261204061402.wtqovkkwozxn2ww6@zmm>
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
 <CGME20261201160304epcas5p2520289c43ce1b624d18948f74f14a601@epcas5p2.samsung.com>
 <20261201155938.3028275-10-nj.shetty@samsung.com>
 <sashiko-outbox-243800@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-243800@kernel.org>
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:16:50PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] iomap: blocking -EAGAIN on -EBUSY in __iomap_dio_rw() breaks
>   XFS and IOPOLL
> --
> 
> commit e6c38297f83152550306506a0aa0d60de11399b1
> Author: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
> 
> iomap: don't ask for a buffered fallback for dma-buf iterators
> 
> This commit updates __iomap_dio_rw() so that dma-buf iterators do not
> return -ENOTBLK to request a buffered I/O fallback, instead mapping page
> invalidation -EBUSY failures to -EAGAIN and zero-progress -ENOTBLK
> callbacks to -EOPNOTSUPP.
> 
> > diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> > index 1cd907204501f..be7f3ef57d8a4 100644
> > --- a/fs/iomap/direct-io.c
> > +++ b/fs/iomap/direct-io.c
> [ ... ]
> > @@ -832,6 +834,13 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
> >  					 * the caller tries again.
> >  					 */
> >  					ret = -EAGAIN;
> > +				} else if (iov_iter_is_dmabuf_map(iter)) {
> > +					/*
> > +					 * a busy folio is transient, let the
> > +					 * caller retry the direct write
> > +					 */
> > +					if (ret == -EBUSY)
> > +						ret = -EAGAIN;
> >  				} else {
> >  					/* fall back to buffered write */
> >  					ret = -ENOTBLK;
> 
> [Severity: High]
> Can mapping -EBUSY to -EAGAIN when IOCB_NOWAIT is clear trigger an
> ASSERT failure and an infinite loop in xfs_file_dio_write_unaligned()?
> 
> When IOCB_NOWAIT is not set, kiocb_invalidate_pages() blocks on
> writeback and returns -EBUSY from invalidate_inode_pages2_range() if a
> folio in the target range remains pinned or dirty.  For a sector-aligned
> but block-unaligned blocking direct write in XFS, the exclusive retry
> pass clears IOMAP_DIO_OVERWRITE_ONLY and assumes -EAGAIN can only come
> from the initial overwrite-only attempt:
> 
> fs/xfs/xfs_file.c:xfs_file_dio_write_unaligned() {
>     ...
> retry_exclusive:
> 		iolock = XFS_IOLOCK_EXCL;
> 		flags = IOMAP_DIO_FORCE_WAIT;
>     ...
> 	ret = iomap_dio_rw(iocb, from, &xfs_direct_write_iomap_ops,
> 			   &xfs_dio_write_ops, flags, NULL, 0);
> 
> 	/*
> 	 * Retry unaligned I/O with exclusive blocking semantics if the
> 	 *DIO layer rejected it for mapping or locking reasons. If we are
> 	 * doing nonblocking user I/O, propagate the error.
> 	 */
> 	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT)) {
> 		ASSERT(flags & IOMAP_DIO_OVERWRITE_ONLY);
> 		xfs_iunlock(ip, iolock);
> 		goto retry_exclusive;
> 	}
>     ...
> }
> 
> Returning -EAGAIN on the retry_exclusive pass trips this ASSERT and
> loops back to retry_exclusive indefinitely while the folio stays busy.

Correct, maybe just return original error when the iter is dmabuf 
without the EAGAIN convertion. Will send a new patch soon. 

> On an io_uring ring configured with IORING_SETUP_IOPOLL, returning
> -EAGAIN to a blocking io-wq worker similarly causes io_write() and
> io_wq_submit_work() to spin retrying io_issue_sqe().  Leaving ret as
> -EBUSY returns the invalidation failure directly to the caller.
> 
IOPOLL can't be used with dma-buf, there is check in __io_register_dmabuf
and return -EOPNOTSUPP.
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261201155938.3028275-1-nj.shetty@samsung.com?part=9
