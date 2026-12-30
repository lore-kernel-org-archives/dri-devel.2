Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C06A2606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 21:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=TL87bYoP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2C7A310F03C;
	Wed, 30 Dec 2026 21:49:35 +0000 (UTC)
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com
 [165.173.180.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA79410F03C
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 21:49:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1798667360; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=hYpbOcrsKb08pRpvVyKrDnwqeDLbdp4rUYk/Kxje6Ao3fBBBrhwh4w7EFtigdAdjwUabvfIciqtaA127CrgrRD6UvktuPzdElkLjKMLtb/q4nJ7O8UWKxpUffcz/V/TBC4U4LImKcyBGpIrBkEexu/WIbjYkjkkK4b/vUktXupo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1798667360;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=NzEQ7+NGoR1wFkGYs2UyaU63eO9nqfnf8jO3MVKuWAw=; 
 b=LmZQP7zPAWHntiu0auqdXTFGky8jfa5OqMNSTwYg0AX5b00SGDEX7+CmUW/qGfCqxkND8f+ckQdpvN31tytYu2zNuJkQhOGTy05gljVDNCl2kRhsYdVL6UuOTcHu8ZgL+MAvjmT9cffiWRYQiEmfvNJhJNfZNUuDRhpNJVTcQ6Q=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=collabora.com;
 spf=pass  smtp.mailfrom=deborah.brouwer@collabora.com;
 dmarc=pass header.from=<deborah.brouwer@collabora.com>
DKIM-Signature: a=rsa-sha256;
 b=TL87bYoPMMeQGlgjOpms9g0/YwUMpD2gwCR8mveaKBHyLTSitDfIanY8WxVTtgSrRycrvlR5Il1X6lSCFfw2EtPn5Y50EQDE6IAHurWGTV1HPXt6uqI0ebSgZ/qduWD4sKt5ofconQBMglhqBucoMyxVqMD8lf5MWMdy3vHtZB8=;
 c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1;
 bh=NzEQ7+NGoR1wFkGYs2UyaU63eO9nqfnf8jO3MVKuWAw=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798667357825461.61253010265625; 
 Wed, 30 Dec 2026 13:49:17 -0800 (PST)
Date: Wed, 30 Dec 2026 14:49:16 -0700
From: Deborah Brouwer <deborah.brouwer@collabora.com>
To: Bohdan Tsap <bohdaq@gmail.com>
Cc: daniel.almeida@collabora.com, aliceryhl@google.com, dakr@kernel.org,
 airlied@gmail.com, simona@ffwll.ch, ojeda@kernel.org,
 boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org
Subject: Re: [PATCH] drm/tyr: add missing newlines to log messages
Message-ID: <azV8XFvlW4uI4ULd@um790>
References: <20261230195020.3342228-1-bohdaq@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261230195020.3342228-1-bohdaq@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.657.1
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 30, 2026 at 08:50:20PM +0100, Bohdan Tsap wrote:
> None of the dev_*!() calls in Tyr end their format string with '\n'.
> The Rust macros, like their C counterparts, don't add one, so each
> message stays an open record until the next printk and can reach the
> console late or be merged with the following line.

I'm not sure this is correct. For example take the dev_err macro in
device.rs. It calls:
 Device::pr_err()
   Device::printk()
     bindings::_dev_printk()
then in drivers/base/core.c we have __dev_printk()
if there is a device then it calls dev_printk_emit()
 which calls dev_vprintk_emit()
   which calls set_dev_info() to populate the device info
   and then calls vprintk_emit()
     which calls vprintk_store()
And in vprintk_store(), the dev_info argument is always non-null along
this path, so that the LOG_NEWLINE flag is added automatically. And once
LOG_NEWLINE is set, prb_final_commit() runs.

This is also consistent with my experience running Tyr, where the device log
messages have always appeared on separate lines and without any obvious delay.

So I don't think these changes are necessary? Or perhaps you have
observed some different behaviour?

Thanks,
Deborah

> 
> End all format strings with '\n', and let rustfmt reflow the two calls
> that now exceed the line limit. No message text changes.
> 
> The messages were added over many commits, starting with the initial
> driver, so there is no single Fixes: tag.
> 
> Suggested-by: Miguel Ojeda <ojeda@kernel.org>
> Link: https://github.com/Rust-for-Linux/linux/issues/1139
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Bohdan Tsap <bohdaq@gmail.com>
> ---
>  drivers/gpu/drm/tyr/driver.rs            |  4 +-
>  drivers/gpu/drm/tyr/fw.rs                |  6 +--
>  drivers/gpu/drm/tyr/fw/parser.rs         | 42 ++++++++++-----------
>  drivers/gpu/drm/tyr/gem.rs               |  4 +-
>  drivers/gpu/drm/tyr/gpu.rs               |  8 ++--
>  drivers/gpu/drm/tyr/mmu.rs               |  2 +-
>  drivers/gpu/drm/tyr/mmu/address_space.rs |  6 +--
>  drivers/gpu/drm/tyr/vm.rs                | 47 ++++++++++++++----------
>  8 files changed, 64 insertions(+), 55 deletions(-)
> 
> diff --git a/drivers/gpu/drm/tyr/driver.rs b/drivers/gpu/drm/tyr/driver.rs
> index a2fa7350f144..7b85d79a2a73 100644
> --- a/drivers/gpu/drm/tyr/driver.rs
> +++ b/drivers/gpu/drm/tyr/driver.rs
> @@ -105,7 +105,7 @@ fn issue_soft_reset(dev: &Device, iomem: &IoMem<'_>) -> Result {
>          time::Delta::from_millis(1),
>          time::Delta::from_millis(100),
>      )
> -    .inspect_err(|_| dev_err!(dev, "GPU reset failed."))?;
> +    .inspect_err(|_| dev_err!(dev, "GPU reset failed.\n"))?;
>  
>      Ok(())
>  }
> @@ -185,7 +185,7 @@ fn probe<'bound>(
>                          }),
>                      }),
>                  )},
> -                _: { dev_dbg!(pdev, "Tyr initialized correctly.") },
> +                _: { dev_dbg!(pdev, "Tyr initialized correctly.\n") },
>              }))
>          })
>      }
> diff --git a/drivers/gpu/drm/tyr/fw.rs b/drivers/gpu/drm/tyr/fw.rs
> index 19607c50d595..ed4268188bb4 100644
> --- a/drivers/gpu/drm/tyr/fw.rs
> +++ b/drivers/gpu/drm/tyr/fw.rs
> @@ -184,7 +184,7 @@ fn init_section_mem(dev: &Device, mem: &mut KernelBo<'_, '_>, data: &KVec<u8>) -
>          let size = mem.bo().size();
>  
>          if data.len() > size {
> -            dev_err!(dev, "fw section {} bigger than BO {}", data.len(), size);
> +            dev_err!(dev, "fw section {} bigger than BO {}\n", data.len(), size);
>              return Err(EINVAL);
>          }
>  
> @@ -291,7 +291,7 @@ pub(crate) fn boot(&self) -> Result {
>              let status = io.read(MCU_STATUS);
>              dev_err!(
>                  self.with_vm(|vm| vm.dev()),
> -                "MCU failed to boot, status: {:?}",
> +                "MCU failed to boot, status: {:?}\n",
>                  status.value()
>              );
>              return Err(e);
> @@ -315,7 +315,7 @@ fn stop(&self) -> Result {
>              let status = io.read(MCU_STATUS);
>              dev_err!(
>                  self.with_vm(|vm| vm.dev()),
> -                "MCU failed to stop, status: {:?}",
> +                "MCU failed to stop, status: {:?}\n",
>                  status.value()
>              );
>              return Err(e);
> diff --git a/drivers/gpu/drm/tyr/fw/parser.rs b/drivers/gpu/drm/tyr/fw/parser.rs
> index 6a92b62ef2a4..f6d2cc84b818 100644
> --- a/drivers/gpu/drm/tyr/fw/parser.rs
> +++ b/drivers/gpu/drm/tyr/fw/parser.rs
> @@ -82,7 +82,7 @@ fn view(&self, range: Range<usize>) -> Result<Cursor<'_>> {
>          if range.start < self.pos || range.end > self.data.len() {
>              dev_err!(
>                  self.dev,
> -                "Invalid cursor range {:?} for data of length {}",
> +                "Invalid cursor range {:?} for data of length {}\n",
>                  range,
>                  self.data.len()
>              );
> @@ -107,7 +107,7 @@ fn read(&mut self, nbytes: usize) -> Result<&[u8]> {
>          if end > self.data.len() {
>              dev_err!(
>                  self.dev,
> -                "Invalid firmware file: read of size {} at position {} is out of bounds",
> +                "Invalid firmware file: read of size {} at position {} is out of bounds\n",
>                  nbytes,
>                  start,
>              );
> @@ -151,7 +151,7 @@ fn advance(&mut self, nbytes: usize) -> Result {
>          if self.pos + nbytes > self.data.len() {
>              dev_err!(
>                  self.dev,
> -                "Invalid firmware file: advance of size {} at position {} is out of bounds",
> +                "Invalid firmware file: advance of size {} at position {} is out of bounds\n",
>                  nbytes,
>                  self.pos,
>              );
> @@ -197,7 +197,7 @@ pub(super) fn parse(&mut self) -> Result<KVec<ParsedSection>> {
>                  }) {
>                      dev_err!(
>                          self.cursor.dev,
> -                        "Firmware virtual address range {:#x}..{:#x} overlaps another section",
> +                        "Firmware virtual address range {:#x}..{:#x} overlaps another section\n",
>                          inner.va.start,
>                          inner.va.end
>                      );
> @@ -209,7 +209,7 @@ pub(super) fn parse(&mut self) -> Result<KVec<ParsedSection>> {
>          }
>  
>          if parsed_sections.is_empty() {
> -            dev_err!(self.cursor.dev, "Firmware contains no loadable sections");
> +            dev_err!(self.cursor.dev, "Firmware contains no loadable sections\n");
>              return Err(EINVAL);
>          }
>  
> @@ -220,13 +220,13 @@ fn parse_fw_header(&mut self) -> Result<FirmwareHeader> {
>          let fw_header: FirmwareHeader = match FirmwareHeader::new(&mut self.cursor) {
>              Ok(fw_header) => fw_header,
>              Err(e) => {
> -                dev_err!(self.cursor.dev, "Invalid firmware file: {}", e.to_errno());
> +                dev_err!(self.cursor.dev, "Invalid firmware file: {}\n", e.to_errno());
>                  return Err(e);
>              }
>          };
>  
>          if usize::from_safe_cast(fw_header.size) > self.cursor.len() {
> -            dev_err!(self.cursor.dev, "Firmware image is truncated");
> +            dev_err!(self.cursor.dev, "Firmware image is truncated\n");
>              return Err(EINVAL);
>          }
>          Ok(fw_header)
> @@ -242,7 +242,7 @@ fn parse_entry(&mut self, header_end: usize) -> Result<EntrySection> {
>          if entry_header_end > header_end {
>              dev_err!(
>                  self.cursor.dev,
> -                "Firmware entry header at {:#x} exceeds header region ending at {:#x}",
> +                "Firmware entry header at {:#x} exceeds header region ending at {:#x}\n",
>                  entry_start,
>                  header_end
>              );
> @@ -263,7 +263,7 @@ fn parse_entry(&mut self, header_end: usize) -> Result<EntrySection> {
>          {
>              dev_err!(
>                  self.cursor.dev,
> -                "Firmware entry isn't 32 bit aligned, offset={:#x} size={:#x}",
> +                "Firmware entry isn't 32 bit aligned, offset={:#x} size={:#x}\n",
>                  self.cursor.pos() - size_of::<u32>(),
>                  entry_size
>              );
> @@ -275,7 +275,7 @@ fn parse_entry(&mut self, header_end: usize) -> Result<EntrySection> {
>          if entry_end > header_end {
>              dev_err!(
>                  self.cursor.dev,
> -                "Firmware entry at {:#x} extends beyond header region ending at {:#x}",
> +                "Firmware entry at {:#x} extends beyond header region ending at {:#x}\n",
>                  entry_start,
>                  header_end
>              );
> @@ -306,7 +306,7 @@ fn parse_entry(&mut self, header_end: usize) -> Result<EntrySection> {
>                      } else {
>                          dev_err!(
>                              self.cursor.dev,
> -                            "Failed to handle firmware entry type: {}",
> +                            "Failed to handle firmware entry type: {}\n",
>                              entry_section.entry_hdr.entry_type_raw().get()
>                          );
>                          Err(EINVAL)
> @@ -331,7 +331,7 @@ fn parse_section_entry(
>          if section_hdr.data.end < section_hdr.data.start {
>              dev_err!(
>                  entry_cursor.dev,
> -                "Firmware corrupted, data.end < data.start (0x{:x} < 0x{:x})",
> +                "Firmware corrupted, data.end < data.start (0x{:x} < 0x{:x})\n",
>                  section_hdr.data.end,
>                  section_hdr.data.start
>              );
> @@ -341,7 +341,7 @@ fn parse_section_entry(
>          if usize::from_safe_cast(section_hdr.data.end) > firmware_size {
>              dev_err!(
>                  entry_cursor.dev,
> -                "Firmware data range {:#x}..{:#x} exceeds firmware size {:#x}",
> +                "Firmware data range {:#x}..{:#x} exceeds firmware size {:#x}\n",
>                  section_hdr.data.start,
>                  section_hdr.data.end,
>                  firmware_size,
> @@ -352,7 +352,7 @@ fn parse_section_entry(
>          if section_hdr.va.start % u32::SZ_4K != 0 || section_hdr.va.end % u32::SZ_4K != 0 {
>              dev_err!(
>                  entry_cursor.dev,
> -                "Firmware virtual address range {:#x}..{:#x} is not page aligned",
> +                "Firmware virtual address range {:#x}..{:#x} is not page aligned\n",
>                  section_hdr.va.start,
>                  section_hdr.va.end
>              );
> @@ -362,7 +362,7 @@ fn parse_section_entry(
>          if section_hdr.section_flags.prot() {
>              dev_dbg!(
>                  entry_cursor.dev,
> -                "Firmware protected mode entry not supported, ignoring"
> +                "Firmware protected mode entry not supported, ignoring\n"
>              );
>              return Ok(None);
>          }
> @@ -372,7 +372,7 @@ fn parse_section_entry(
>          {
>              dev_err!(
>                  entry_cursor.dev,
> -                "Interface at 0x{:x} must be shared",
> +                "Interface at 0x{:x} must be shared\n",
>                  CSF_MCU_SHARED_REGION_START
>              );
>              return Err(EINVAL);
> @@ -381,7 +381,7 @@ fn parse_section_entry(
>          if section_hdr.data.len() > section_hdr.va.len() {
>              dev_err!(
>                  entry_cursor.dev,
> -                "Firmware corrupted, section data exceeds section size"
> +                "Firmware corrupted, section data exceeds section size\n"
>              );
>              return Err(EINVAL);
>          }
> @@ -453,7 +453,7 @@ impl FirmwareHeader {
>      fn new(cursor: &mut Cursor<'_>) -> Result<Self> {
>          let magic = cursor.read_u32()?;
>          if magic != Self::FW_BINARY_MAGIC {
> -            dev_err!(cursor.dev, "Invalid firmware magic");
> +            dev_err!(cursor.dev, "Invalid firmware magic\n");
>              return Err(EINVAL);
>          }
>  
> @@ -463,7 +463,7 @@ fn new(cursor: &mut Cursor<'_>) -> Result<Self> {
>          if major > Self::FW_BINARY_MAJOR_MAX {
>              dev_err!(
>                  cursor.dev,
> -                "Unsupported firmware binary header version {}.{} (expected {}.x)",
> +                "Unsupported firmware binary header version {}.{} (expected {}.x)\n",
>                  major,
>                  minor,
>                  Self::FW_BINARY_MAJOR_MAX
> @@ -479,7 +479,7 @@ fn new(cursor: &mut Cursor<'_>) -> Result<Self> {
>          if padding1 != 0 || padding2 != 0 {
>              dev_err!(
>                  cursor.dev,
> -                "Invalid firmware file: header padding is not zero"
> +                "Invalid firmware file: header padding is not zero\n"
>              );
>              return Err(EINVAL);
>          }
> @@ -523,7 +523,7 @@ fn new(cursor: &mut Cursor<'_>) -> Result<Self> {
>          if va.end < va.start {
>              dev_err!(
>                  cursor.dev,
> -                "Invalid firmware file: VA end precedes start at pos {}",
> +                "Invalid firmware file: VA end precedes start at pos {}\n",
>                  cursor.pos(),
>              );
>              return Err(EINVAL);
> diff --git a/drivers/gpu/drm/tyr/gem.rs b/drivers/gpu/drm/tyr/gem.rs
> index a1840ae81094..400f46c0259a 100644
> --- a/drivers/gpu/drm/tyr/gem.rs
> +++ b/drivers/gpu/drm/tyr/gem.rs
> @@ -106,7 +106,7 @@ pub(crate) fn new(
>          flags: VmMapFlags,
>      ) -> Result<Self> {
>          if size == 0 {
> -            dev_err!(vm.dev(), "Cannot create KernelBo with size 0");
> +            dev_err!(vm.dev(), "Cannot create KernelBo with size 0\n");
>              return Err(EINVAL);
>          }
>  
> @@ -151,7 +151,7 @@ fn drop(&mut self) {
>              // The physical pages won't be freed or reallocated.
>              dev_err!(
>                  self.vm.dev(),
> -                "Failed to unmap KernelBo range {:#x}..{:#x}: {:?}",
> +                "Failed to unmap KernelBo range {:#x}..{:#x}: {:?}\n",
>                  self.va_range.start,
>                  self.va_range.end,
>                  e
> diff --git a/drivers/gpu/drm/tyr/gpu.rs b/drivers/gpu/drm/tyr/gpu.rs
> index 058863a6b70b..f362b4462c49 100644
> --- a/drivers/gpu/drm/tyr/gpu.rs
> +++ b/drivers/gpu/drm/tyr/gpu.rs
> @@ -97,7 +97,7 @@ pub(crate) fn log(&self, dev: &Device<Bound>) {
>  
>          dev_info!(
>              dev,
> -            "mali-{} GPU_ID 0x{:x} major 0x{:x} minor 0x{:x} status 0x{:x}",
> +            "mali-{} GPU_ID 0x{:x} major 0x{:x} minor 0x{:x} status 0x{:x}\n",
>              model_name,
>              gpu_id.into_raw(),
>              gpu_id.ver_major().get(),
> @@ -107,7 +107,7 @@ pub(crate) fn log(&self, dev: &Device<Bound>) {
>  
>          dev_info!(
>              dev,
> -            "Features: L2:{:#x} Tiler:{:#x} Mem:{:#x} MMU:{:#x} AS:{:#x}",
> +            "Features: L2:{:#x} Tiler:{:#x} Mem:{:#x} MMU:{:#x} AS:{:#x}\n",
>              self.l2_features,
>              self.tiler_features,
>              self.mem_features,
> @@ -117,7 +117,7 @@ pub(crate) fn log(&self, dev: &Device<Bound>) {
>  
>          dev_info!(
>              dev,
> -            "shader_present=0x{:016x} l2_present=0x{:016x} tiler_present=0x{:016x}",
> +            "shader_present=0x{:016x} l2_present=0x{:016x} tiler_present=0x{:016x}\n",
>              self.shader_present,
>              self.l2_present,
>              self.tiler_present,
> @@ -161,7 +161,7 @@ pub(crate) fn l2_power_on(dev: &Device, io: &IoMem<'_>) -> Result {
>          Delta::from_millis(1),
>          Delta::from_millis(100),
>      )
> -    .inspect_err(|_| dev_err!(dev, "Failed to power on the GPU."))?;
> +    .inspect_err(|_| dev_err!(dev, "Failed to power on the GPU.\n"))?;
>  
>      Ok(())
>  }
> diff --git a/drivers/gpu/drm/tyr/mmu.rs b/drivers/gpu/drm/tyr/mmu.rs
> index 03c2df8f33e2..c0d6401db42a 100644
> --- a/drivers/gpu/drm/tyr/mmu.rs
> +++ b/drivers/gpu/drm/tyr/mmu.rs
> @@ -69,7 +69,7 @@ pub(crate) fn new(
>                      SlotManager::new(address_space_manager, slot_count).inspect_err(|e| {
>                          dev_err!(
>                              dev,
> -                            "Failed to initialize MMU slot manager with {} slots: {:?}",
> +                            "Failed to initialize MMU slot manager with {} slots: {:?}\n",
>                              slot_count,
>                              e
>                          );
> diff --git a/drivers/gpu/drm/tyr/mmu/address_space.rs b/drivers/gpu/drm/tyr/mmu/address_space.rs
> index 6b6888049564..f87213507bad 100644
> --- a/drivers/gpu/drm/tyr/mmu/address_space.rs
> +++ b/drivers/gpu/drm/tyr/mmu/address_space.rs
> @@ -172,7 +172,7 @@ pub(super) fn new(
>          if as_present.trailing_ones() != as_present.count_ones() {
>              dev_err!(
>                  dev,
> -                "Sparse AS_PRESENT mask is unsupported: {:#x}",
> +                "Sparse AS_PRESENT mask is unsupported: {:#x}\n",
>                  as_present
>              );
>              return Err(EINVAL);
> @@ -194,7 +194,7 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
>          if as_nr >= MAX_AS {
>              dev_err!(
>                  self.dev,
> -                "AS slot {} out of valid range (max {})",
> +                "AS slot {} out of valid range (max {})\n",
>                  as_nr,
>                  MAX_AS
>              );
> @@ -204,7 +204,7 @@ fn validate_as_slot(&self, as_nr: usize) -> Result {
>          if (self.as_present & (1 << as_nr)) == 0 {
>              dev_err!(
>                  self.dev,
> -                "AS slot {} not present in hardware (AS_PRESENT={:#x})",
> +                "AS slot {} not present in hardware (AS_PRESENT={:#x})\n",
>                  as_nr,
>                  self.as_present
>              );
> diff --git a/drivers/gpu/drm/tyr/vm.rs b/drivers/gpu/drm/tyr/vm.rs
> index 2177ccd2f631..98c000e21113 100644
> --- a/drivers/gpu/drm/tyr/vm.rs
> +++ b/drivers/gpu/drm/tyr/vm.rs
> @@ -332,11 +332,11 @@ fn extend_lock(&mut self, region: Range<u64>) -> Result {
>  impl Drop for PtUpdateContext<'_, '_> {
>      fn drop(&mut self) {
>          if let Err(e) = self.mmu.end_vm_update(self.as_data) {
> -            dev_err!(self.dev, "Failed to end VM update {:?}", e);
> +            dev_err!(self.dev, "Failed to end VM update {:?}\n", e);
>          }
>  
>          if let Err(e) = self.mmu.flush_vm(self.as_data) {
> -            dev_err!(self.dev, "Failed to flush VM {:?}", e);
> +            dev_err!(self.dev, "Failed to flush VM {:?}\n", e);
>          }
>      }
>  }
> @@ -459,7 +459,7 @@ pub(crate) fn new<'b>(
>  
>              // dummy_obj is used to initialize the GPUVM tree.
>              let dummy_obj = gem::new_dummy_object(ddev).inspect_err(|e| {
> -                dev_err!(dev, "Failed to create dummy GEM object: {:?}", e);
> +                dev_err!(dev, "Failed to create dummy GEM object: {:?}\n", e);
>              })?;
>  
>              let gpuvm_unique = GpuVm::new::<Error, _>(
> @@ -474,7 +474,7 @@ pub(crate) fn new<'b>(
>                  },
>              )
>              .inspect_err(|e| {
> -                dev_err!(dev, "Failed to create GpuVm: {:?}", e);
> +                dev_err!(dev, "Failed to create GpuVm: {:?}\n", e);
>              })?;
>              let gpuvm = ARef::from(&*gpuvm_unique);
>  
> @@ -501,14 +501,14 @@ pub(crate) fn activate(&self) -> Result {
>          self.mmu
>              .activate_vm(self.as_data.as_arc_borrow())
>              .inspect_err(|e| {
> -                dev_err!(self.dev, "Failed to activate VM: {:?}", e);
> +                dev_err!(self.dev, "Failed to activate VM: {:?}\n", e);
>              })
>      }
>  
>      /// Deactivate the VM by evicting it from its address space slot.
>      fn deactivate(&self) -> Result {
>          self.mmu.deactivate_vm(&self.as_data).inspect_err(|e| {
> -            dev_err!(self.dev, "Failed to deactivate VM: {:?}", e);
> +            dev_err!(self.dev, "Failed to deactivate VM: {:?}\n", e);
>          })
>      }
>  
> @@ -519,7 +519,11 @@ pub(crate) fn kill(&self) {
>          let _ = self
>              .unmap_range(self.va_range.start, self.va_range.end - self.va_range.start)
>              .inspect_err(|e| {
> -                dev_err!(self.dev, "Failed to unmap range during deactivate: {:?}", e);
> +                dev_err!(
> +                    self.dev,
> +                    "Failed to unmap range during deactivate: {:?}\n",
> +                    e
> +                );
>              });
>      }
>  
> @@ -607,7 +611,7 @@ pub(crate) fn map_bo_range(
>          if bo_end > bo_size {
>              dev_err!(
>                  self.dev,
> -                "BO mapping range {:#x}..{:#x} exceeds BO size {:#x}",
> +                "BO mapping range {:#x}..{:#x} exceeds BO size {:#x}\n",
>                  bo_offset,
>                  bo_end,
>                  bo_size
> @@ -657,7 +661,7 @@ pub(crate) fn unmap_range(&self, va: u64, size: u64) -> Result {
>          if va < self.va_range.start || end > self.va_range.end {
>              dev_err!(
>                  self.dev,
> -                "Unmap range {:#x}..{:#x} exceeds VM range {:#x}..{:#x}",
> +                "Unmap range {:#x}..{:#x} exceeds VM range {:#x}..{:#x}\n",
>                  va,
>                  end,
>                  self.va_range.start,
> @@ -726,7 +730,7 @@ fn sm_step_map<'op>(
>          if gem_range_end > u64::from_safe_cast(op.obj().size()) {
>              dev_err!(
>                  context.dev,
> -                "Requested GEM range ends at {} which is beyond the GEM buffer size {}",
> +                "Requested GEM range ends at {} which is beyond the GEM buffer size {}\n",
>                  gem_range_end,
>                  op.obj().size()
>              );
> @@ -737,7 +741,7 @@ fn sm_step_map<'op>(
>          let gpuva = context.preallocated_gpuva()?;
>  
>          let sgt = op.obj().sg_table(context.dev).inspect_err(|e| {
> -            dev_err!(context.dev, "Failed to get sg_table: {:?}", e);
> +            dev_err!(context.dev, "Failed to get sg_table: {:?}\n", e);
>          })?;
>          let prot = match &context.op_type {
>              PtOpType::Map(args) => args.prot,
> @@ -802,7 +806,7 @@ fn sm_step_map<'op>(
>  
>              dev_err!(
>                  context.dev,
> -                "SG table is too small for requested mapping: {} bytes remain",
> +                "SG table is too small for requested mapping: {} bytes remain\n",
>                  bytes_left_to_map
>              );
>  
> @@ -827,7 +831,7 @@ fn sm_step_unmap<'op>(
>          self.unmap(context, region.clone()).inspect_err(|e| {
>              dev_err!(
>                  context.dev,
> -                "Failed to unmap region {:#x}..{:#x}: {:?}",
> +                "Failed to unmap region {:#x}..{:#x}: {:?}\n",
>                  region.start,
>                  region.end,
>                  e
> @@ -904,7 +908,7 @@ fn sm_step_remap<'op>(
>              self.unmap(context, region.clone()).inspect_err(|e| {
>                  dev_err!(
>                      context.dev,
> -                    "Failed to unmap remap region {:#x}..{:#x}: {:?}",
> +                    "Failed to unmap remap region {:#x}..{:#x}: {:?}\n",
>                      region.start,
>                      region.end,
>                      e
> @@ -1055,7 +1059,7 @@ fn pt_map(
>              Err(_) => {
>                  dev_err!(
>                      dev,
> -                    "curr_iova {:#x} cannot be represented as usize (max {:#x})",
> +                    "curr_iova {:#x} cannot be represented as usize (max {:#x})\n",
>                      curr_iova,
>                      usize::MAX
>                  );
> @@ -1084,7 +1088,12 @@ fn pt_map(
>          if let Err(e) = result {
>              // If map_pages fails, mapped will be zero because the ARM LPAE backend
>              // only updates the mapped value after the entire request succeeds.
> -            dev_err!(dev, "pt.map_pages failed at iova {:#x}: {:?}", curr_iova, e);
> +            dev_err!(
> +                dev,
> +                "pt.map_pages failed at iova {:#x}: {:?}\n",
> +                curr_iova,
> +                e
> +            );
>              if segment_mapped > 0 {
>                  let _ = pt_unmap(dev, pt, iova..(iova + segment_mapped));
>              }
> @@ -1092,7 +1101,7 @@ fn pt_map(
>          }
>  
>          if mapped == 0 {
> -            dev_err!(dev, "Failed to map any pages at iova {:#x}", curr_iova);
> +            dev_err!(dev, "Failed to map any pages at iova {:#x}\n", curr_iova);
>              if segment_mapped > 0 {
>                  let _ = pt_unmap(dev, pt, iova..(iova + segment_mapped));
>              }
> @@ -1125,7 +1134,7 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>)
>          let iova_usize = usize::try_from(iova).map_err(|_| {
>              dev_err!(
>                  dev,
> -                "IOVA {:#x} cannot be represented as usize (max {:#x})",
> +                "IOVA {:#x} cannot be represented as usize (max {:#x})\n",
>                  iova,
>                  usize::MAX
>              );
> @@ -1141,7 +1150,7 @@ fn pt_unmap(dev: &Device, pt: &IoPageTable<'_, ARM64LPAES1>, range: Range<u64>)
>          let unmapped = unsafe { pt.unmap_pages(iova_usize, pgsize, pgcount) };
>  
>          if unmapped == 0 {
> -            dev_err!(dev, "Failed to unmap any bytes at iova {:#x}", iova_usize);
> +            dev_err!(dev, "Failed to unmap any bytes at iova {:#x}\n", iova_usize);
>              return Err(EINVAL);
>          }
>  
> -- 
> 2.43.0
> 
