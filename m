Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ED8606A680
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 17:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bQHLfUve
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 84F1B10EC3E;
	Fri,  4 Dec 2026 17:38:00 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A2E610EC3E
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 17:37:54 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bb6860f867so65625e9.1
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 09:37:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405872; cv=none;
 d=google.com; s=arc-20260327;
 b=bLkixQ8yYGxyzdO/XC4YLhPyJQFuscjEB7cgj0xirkUPN4u1oEDr8uD54llyVEDOjl
 k8MuD9/ThtHa5iiLVJyXlbqdz+xyHdP13zLo8I+Xtevltw6sgCM4rwv+zuRaJL4qqGIP
 qSSPd3Hh/eAgiyzJOcPpzFZLLMLqDKmCB+n2cgOwAy13KLR5/oX3XPUCFHvlVxPyJ9q0
 PfR2slyY3JJrX9Gym/b4bb3CB/e5TVVajFSc3oJ85j5KKEotbc20IMoJ60DP2P9ky+Gx
 5uI42uAgyiLXEjjRa9dESt/Ax4aXBrrG1ruccK6YYVKYV32i6aRu2ZJRPuQKAM9vIget
 uVKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
 fh=3Dvj1baNc0beyR4T2ZrAn6Mj5ACWd01dT4gZIHpOG0A=;
 b=mhmBNiKTzN5fKvRgvXIU0EA3vetx4hjvXCPXhZmcA5x03Pl5gfE77Ql74PAEDpEQpa
 PEypkZkazAONp36OUfZN6COaHw1aahG7aVPIfeI5O0cA2+v8LUS5NJr2FpvCCOT9k4SI
 KZCL5CbJP6AbEpkw75Ifgn2wEwqZQlu5SCZSgyP07napDvQ8i6wiZRDsDNoax860uLQI
 5SIylI9bbr0VkbjUtlIFMH5GZCF0ucXojAWnhxiM0TbFV54UYK1H68yuCQa2zK4g7Gzt
 97AHJoMMTTTAT3/y+Ec4GAkAb2uXoz0V6tdsmCZL6w/OUIhT34T8i/XF5LiaQpDY7hkr
 oz9Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796405872; x=1797010672;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
 b=bQHLfUveYI/U4EirYwdm+8cq3vkdDdzTfZJpSi6UMhFT9HVe/P+XM221XEGOfqysW1
 wmO0+97FCM0ax6A0CQqqH4ScjJivISpybUkBZOrBNOuV+Ujh6YRBBj9wm3hVEm3tXoP1
 msK5f/RZVt1B2pLUGQNRAtZ8Y0Gd3NYtfgvZDkcsuKoQ19C/plkvhfuzv1dXBpNGfEJK
 Ap0CjISV0fFTzwwZvDXpTqb1TQDqSfs5eh0QgKTY+ZzAulpi9RSDRBpmdxViOfh6EO5A
 0dVQFyBD/IAaYBRV86gkOr2s0exd66xcd9imX8AjndlaOFPycfBpydQzLid8zhRKSy61
 BK3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796405872; x=1797010672;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3QXGc086xcmIWcd3tqFZv++RaGuJibjb1p/Zh6nCp6o=;
 b=VF2PkK6or9qDA1NdQmgANOb4jvJFlXTEFQxsB/j8Z2mBx6TDHBzHoFqqqcGveNkm+Z
 iFzJuCP+YwDgsQfBDtDF2xumUJ+zxJexUruruvnc2mGXxFhl5LX1GP3wLZgu6mKMg/OJ
 y4l6bGXTlDoghgD1kxMaj4TiVeiGE7vy+1XxtBpEgqxczF901mRgtqv1QYvHQ24dRUzT
 ND5Szil98caQoNCEpAB9q1CgWmp7AjYL+8Likwi4rYbwMbvDmvCzNVpOMzm7U1WtpwCG
 5YpO63bykp1+oREAzThSB+BxSqYpEje9bohhDHQOMqrA4OIpPehpdE0/IXUjzYQjZwVb
 513w==
X-Forwarded-Encrypted: i=1;
 AL+hErHhI1kG/2MpTzVlf2Lfq2+fiyzn25+yaWyOECylWukDV568evl2kLeX/Xh7gmLTog553UepkPTohas=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/1xEVqsYfBK5XNDWJ/MLEozpoz1XR6hg/Cgo5YRJkFc+CPXpJg
 emtfASpB8+q2qRmwfVZk5Iyrze6dX1ut6PpWBS1ekNIEbLezRGF05xhED+3ICyu4yzh4eA6Ey39
 KnQSVWUeYk2R8yDUevLT/jYZ8QNNUgKXEGgR2aI8C
X-Gm-Gg: AZFdTZdOCWpbkg2922NlvcXJTa2ZGd+17IZEZWS7IQbydFSSDop2osq8G6j0NGjlgEH
 d0S/bb+qWTZV1jBxjENDBHm4XgZYmJluc3AVHGEXsVyA1cq6GrRYsbAqyDOoZCY0Rw7Ei7gkqx+
 LCaefJLtwfMgWDwjEn7xbTXxGsj3OjB/PGXQTz5Z1gdtfCkeYftdULRpfXycfu0nC3GdBalvdnb
 asKtezbEQjYNGov3bx5b2Efd8b4OeGyhX3NF2kAd9FQY7u/3Wx/sdNqAYbWXRUn80u7s9d6LYLt
 Yu2HaIdr6Tx/s6rVrpivvvH/46zDp9Y9OsaK+lKaKIPnqQ7ZfJ4WNNbFtN7uKRJHg28sxyQWq/K
 X5MiiY3vsAs4m9SHwDNp7FQbLj1ATYlI0+wl1cC7l9UH47v+bdI+xL4CKaq5jL6AHooEbdw==
X-Received: by 2002:a05:600c:214e:b0:4a1:eb02:37c with SMTP id
 5b1f17b1804b1-4bbf1093384mr36425e9.6.1796405871973; Fri, 04 Dec 2026 09:37:51
 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev>
 <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-2-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:37:40 -0800
X-Gm-Features: Aa3M54rW6Wkj9awabJLrJNoWuV0idq6c3P_N2gvv_WQk9gXGHdkFaQZotn0RGos
Message-ID: <CABdmKX1wU79BVY8+YUYY2rJMwitxUzqtnLLdGzT0MNWSk33_dw@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] udmabuf: map huge page backed ranges with PMDs
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-23.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> QEMU and crosvm hand guest memory to the host renderer and display as
> udmabufs for virtio-gpu blob resources. The guest memory is a memfd that
> is often backed by 2 MiB huge pages, and the host process mmap()s the
> dma-buf to access it with the CPU.
>
> udmabuf maps every page with its own PTE: the first fault inserts a PFN
> for each 4 KiB page of the whole VMA. Mapping and touching 4 GiB this way
> takes over 200 ms and a million PTEs, although the memory behind it is
> 2048 huge pages.
>
> Add a ->huge_fault() handler that maps a PMD-sized range with one PMD whe=
n
> it is backed by an aligned run of contiguous PFNs, and falls back to PTEs
> otherwise. Limit the pre-mapping on a fault to the PMD-sized range of the
> fault, so that it stays within one page table and never covers a range th=
at
> is mapped with a PMD. Buffers backed by 4 KiB pages now take a fault for
> each PMD-sized range rather than one for the whole VMA, about 1.5 us each=
,
> or under 1 ms per GiB. The THP settings in sysfs don't apply to VM_PFNMAP
> mappings, so only MADV_NOHUGEPAGE and PR_SET_THP_DISABLE stop the PMD
> mappings.
>
> This depends on the series "mm: fix races between huge and non-huge
> faults in PFN mappings", which keeps a PTE fault that races with a PMD
> fault on the same range, after THP was disabled, from hitting a
> VM_BUG_ON or failing with VM_FAULT_OOM.
>
> Mapping a udmabuf over a memfd filled with data and reading a byte of
> each 4 KiB page through the mapping, base and patched kernels alternating
> over 6 rounds of 5 runs (7 runs for shmem 4K), median of the per-round
> medians and range in parentheses; nothp marks a task with
> PR_SET_THP_DISABLE set:
>
>   backing         size         before (ms)         after (ms)   change
>   hugetlb         256M    12.7 (12.6-13.9)      0.9 (0.9-0.9)     -93%
>   hugetlb           1G    50.5 (50.5-50.9)      3.7 (3.6-3.7)     -93%
>   hugetlb           4G       201 (201-202)   13.8 (13.5-13.9)     -93%
>   hugetlb           8G       402 (402-403)   26.8 (26.3-27.0)     -93%
>   shmem THP         1G    50.6 (50.6-50.8)      3.7 (3.6-3.7)     -93%
>   shmem THP         4G       201 (199-203)   13.7 (13.3-13.8)     -93%
>   shmem 4K          1G    50.5 (50.0-50.6)   51.4 (51.2-52.1)      +2%
>   shmem 4K nothp    1G    50.5 (50.2-50.7)   51.4 (51.1-51.5)      +2%
>   shmem 4K          4G       202 (201-202)      204 (204-205)      +1%
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/dma-buf/udmabuf.c | 73 +++++++++++++++++++++++++++++++++++++++++=
++----
>  1 file changed, 68 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
> index 018937435356e..dd98d5a1b69fc 100644
> --- a/drivers/dma-buf/udmabuf.c
> +++ b/drivers/dma-buf/udmabuf.c
> @@ -44,12 +44,67 @@ struct udmabuf {
>         struct miscdevice *device;
>  };
>
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP

I think you can switch both guards to CONFIG_ARCH_SUPPORTS_PMD_PFNMAP
and drop the if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP)) below.
(That's also what the DRM helper does in drm_gem_shmem_helper.c.)

> +/*
> + * Return whether the PMD-sized range of @vma at @addr is backed by one =
aligned
> + * run of contiguous PFNs, which can then be mapped with a single PMD.
> + */
> +static bool udmabuf_pmd_mappable(struct vm_area_struct *vma, unsigned lo=
ng addr,
> +                                unsigned long *pfn)
> +{
> +       struct udmabuf *ubuf =3D vma->vm_private_data;
> +       const pgoff_t nr =3D PMD_SIZE >> PAGE_SHIFT;
> +       unsigned long first;
> +       pgoff_t pgoff, i;
> +
> +       if (!IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP))
> +               return false;
> +
> +       if (!IS_ALIGNED(addr, PMD_SIZE) || addr < vma->vm_start ||
> +           vma->vm_end - addr < PMD_SIZE)
> +               return false;
> +
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

You can use linear_page_index(vma, addr) here and below in udmabuf_vm_fault=
().

> +       if (pgoff >=3D ubuf->pagecount || ubuf->pagecount - pgoff < nr)
> +               return false;
> +
> +       first =3D page_to_pfn(ubuf->pages[pgoff]);
> +       if (!IS_ALIGNED(first, nr))
> +               return false;
> +
> +       for (i =3D 1; i < nr; i++) {
> +               if (page_to_pfn(ubuf->pages[pgoff + i]) !=3D first + i)
> +                       return false;
> +       }
> +
> +       *pfn =3D first;
> +       return true;
> +}
> +
> +/*
> + * The THP settings in /sys/kernel/mm/transparent_hugepage/ don't apply =
to
> + * VM_PFNMAP mappings, so this is called even when THP is set to "never"=
.
> + * Only MADV_NOHUGEPAGE or PR_SET_THP_DISABLE keep it from being called.
> + */
> +static vm_fault_t udmabuf_vm_huge_fault(struct vm_fault *vmf,
> +                                       unsigned int order)
> +{
> +       unsigned long pfn;
> +
> +       if (order !=3D PMD_ORDER ||
> +           !udmabuf_pmd_mappable(vmf->vma, vmf->address & PMD_MASK, &pfn=
))
> +               return VM_FAULT_FALLBACK;
> +
> +       return vmf_insert_pfn_pmd(vmf, pfn, vmf->flags & FAULT_FLAG_WRITE=
);
> +}
> +#endif
> +
>  static vm_fault_t udmabuf_vm_fault(struct vm_fault *vmf)
>  {
>         struct vm_area_struct *vma =3D vmf->vma;
>         struct udmabuf *ubuf =3D vma->vm_private_data;
>         pgoff_t pgoff =3D vmf->pgoff;
> -       unsigned long addr, pfn;
> +       unsigned long addr, end, pfn;
>         vm_fault_t ret;
>
>         if (pgoff >=3D ubuf->pagecount)
> @@ -61,11 +116,16 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *=
vmf)
>         if (ret & VM_FAULT_ERROR)
>                 return ret;
>
> -       /* pre fault */
> -       pgoff =3D vma->vm_pgoff;
> -       addr =3D vma->vm_start;
> +       /*
> +        * Pre-fault the rest of the PMD-sized range of the fault. Stayin=
g
> +        * within its page table keeps the walk off the ranges that
> +        * udmabuf_vm_huge_fault() maps with a PMD.
> +        */
> +       addr =3D max(vma->vm_start, vmf->address & PMD_MASK);
> +       end =3D pmd_addr_end(vmf->address, vma->vm_end);
> +       pgoff =3D vma->vm_pgoff + ((addr - vma->vm_start) >> PAGE_SHIFT);

I saw your reply to sashiko. Kind of too bad we can't use
pte_table_clamped_end(vmf->address, vma->vm_end) (commit 169169e26ab4)
here yet since drm-misc-next is based on 7.4-rc2 and doesn't have it
yet. I guess we have to wait on Lorenzo's series anyway.

> -       for (; addr < vma->vm_end; pgoff++, addr +=3D PAGE_SIZE) {
> +       for (; addr < end; pgoff++, addr +=3D PAGE_SIZE) {
>                 if (addr =3D=3D vmf->address)
>                         continue;
>
> @@ -89,6 +149,9 @@ static vm_fault_t udmabuf_vm_fault(struct vm_fault *vm=
f)
>
>  static const struct vm_operations_struct udmabuf_vm_ops =3D {
>         .fault =3D udmabuf_vm_fault,
> +#ifdef CONFIG_ARCH_SUPPORTS_HUGE_PFNMAP
> +       .huge_fault =3D udmabuf_vm_huge_fault,
> +#endif
>  };
>
>  static int mmap_udmabuf(struct dma_buf *buf, struct vm_area_struct *vma)
>
> --
> 2.43.0
>
